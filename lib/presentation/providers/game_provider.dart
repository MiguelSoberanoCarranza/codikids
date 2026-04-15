import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/storage/progress_storage.dart';
import '../../core/utils/audio_service.dart';
import '../../core/utils/haptic_service.dart';
import '../../data/repositories/level_repository_impl.dart';
import '../../domain/entities/command.dart';
import '../../domain/entities/game_state.dart';
import '../../domain/entities/level.dart';
import '../../domain/entities/position.dart';
import 'dart:async';

/// Game State Notifier
///
/// Manages the game state including command sequences, execution,
/// and level progression. Uses Riverpod for reactive state management.

final audioServiceProvider = Provider((ref) => AudioService());
final hapticServiceProvider = Provider((ref) => HapticService());
final progressStorageProvider = ChangeNotifierProvider((ref) => ProgressStorage());

final levelRepositoryProvider = Provider<LevelRepository>((ref) => LevelRepositoryImpl());

final currentLevelProvider = FutureProvider.family<Level, String>((ref, levelId) async {
  final repository = ref.read(levelRepositoryProvider);
  return await repository.getLevelById(levelId) ?? _fallbackLevel;
});

final gameStateProvider = StateNotifierProvider.family<GameStateNotifier, GameState, String>(
  (ref, levelId) => GameStateNotifier(
    levelId: levelId,
    repository: ref.read(levelRepositoryProvider),
    audioService: ref.read(audioServiceProvider),
    hapticService: ref.read(hapticServiceProvider),
    progressStorage: ref.read(progressStorageProvider),
  ),
);

class GameStateNotifier extends StateNotifier<GameState> {
  final String levelId;
  final LevelRepository repository;
  final AudioService audioService;
  final HapticService hapticService;
  final ProgressStorage progressStorage;
  Timer? _executionTimer;

  GameStateNotifier({
    required this.levelId,
    required this.repository,
    required this.audioService,
    required this.hapticService,
    required this.progressStorage,
  }) : super(_initialState);

  static GameState get _initialState => GameState(
        level: _fallbackLevel,
        currentPosition: Position.initial(),
      );

  Future<void> initialize() async {
    final level = await repository.getLevelById(levelId);
    if (level != null) {
      state = GameState.initial(level);
    }
  }

  /// Add a command to the sequence
  void addCommand(Command command) {
    if (state.isRunning) return;

    final maxCommands = state.level.maxCommands ?? 20;
    if (state.commandSequence.length >= maxCommands) {
      return; // Max commands reached
    }

    audioService.playButtonTap();
    hapticService.lightFeedback();

    List<Command> newSequence;

    // Check if there's an open loop (loopStart without matching loopEnd)
    final openLoopIndex = _findOpenLoopIndex(state.commandSequence);

    if (command.type == CommandType.loopStart) {
      // Just add loopStart - loopEnd will be added explicitly by user
      newSequence = [...state.commandSequence, command];
    } else if (command.type == CommandType.loopEnd) {
      // Add loopEnd to close the open loop with matching loopId
      if (openLoopIndex != -1) {
        final openLoop = state.commandSequence[openLoopIndex];
        // Create a new loopEnd with the correct loopId
        final matchingLoopEnd = Command.loopEnd(
          id: command.id,
          loopId: openLoop.loopId!,
        );
        newSequence = [...state.commandSequence, matchingLoopEnd];
      } else {
        // No open loop, ignore this command
        return;
      }
    } else if (openLoopIndex != -1) {
      // Insert command inside the open loop (before its loopEnd if exists, or at the end of loop)
      final loopEndIndex = _findMatchingLoopEnd(state.commandSequence, openLoopIndex);
      if (loopEndIndex < state.commandSequence.length) {
        // There's a loopEnd, insert before it
        newSequence = [
          ...state.commandSequence.sublist(0, loopEndIndex),
          command,
          ...state.commandSequence.sublist(loopEndIndex),
        ];
      } else {
        // No loopEnd yet, add at the end (inside the loop)
        newSequence = [...state.commandSequence, command];
      }
    } else {
      // Add command at the end
      newSequence = [...state.commandSequence, command];
    }

    state = state.copyWith(commandSequence: newSequence);
  }

  /// Find the index of the last open loop (loopStart without loopEnd)
  int _findOpenLoopIndex(List<Command> sequence) {
    final loopStack = <String>[];
    int? openLoopIndex;

    for (int i = 0; i < sequence.length; i++) {
      final cmd = sequence[i];
      if (cmd.type == CommandType.loopStart && cmd.loopId != null) {
        loopStack.add(cmd.loopId!);
        openLoopIndex = i;
      } else if (cmd.type == CommandType.loopEnd && cmd.loopId != null) {
        if (loopStack.isNotEmpty) {
          loopStack.removeLast();
        }
      }
    }

    // If stack is not empty, there's an open loop
    return loopStack.isNotEmpty ? openLoopIndex! : -1;
  }

  /// Find the index of the loopEnd that matches the loopStart at given index
  int _findMatchingLoopEnd(List<Command> sequence, int loopStartIndex) {
    if (loopStartIndex >= sequence.length) return sequence.length;

    final loopStart = sequence[loopStartIndex];
    if (loopStart.type != CommandType.loopStart || loopStart.loopId == null) {
      return sequence.length;
    }

    final loopId = loopStart.loopId!;
    int depth = 1;

    for (int i = loopStartIndex + 1; i < sequence.length; i++) {
      final cmd = sequence[i];
      if (cmd.type == CommandType.loopStart && cmd.loopId == loopId) {
        depth++;
      } else if (cmd.type == CommandType.loopEnd && cmd.loopId == loopId) {
        depth--;
        if (depth == 0) return i;
      }
    }

    return sequence.length; // No matching end found
  }

  /// Remove a command at specific index
  void removeCommand(int index) {
    if (state.isRunning) return;
    if (index < 0 || index >= state.commandSequence.length) return;

    audioService.playButtonTap();
    hapticService.lightFeedback();

    final command = state.commandSequence[index];

    // If removing a loop start, also remove its matching end
    if (command.type == CommandType.loopStart && command.loopId != null) {
      final newSequence = state.commandSequence.where((c) =>
        c.id != command.id && c.loopId != command.loopId).toList();
      state = state.copyWith(commandSequence: newSequence);
      return;
    }

    // If removing a loop end, also remove its matching start
    if (command.type == CommandType.loopEnd && command.loopId != null) {
      final matchingStart = state.commandSequence.firstWhere(
        (c) => c.type == CommandType.loopStart && c.loopId == command.loopId,
        orElse: () => command,
      );
      final newSequence = state.commandSequence.where((c) =>
        c.id != command.id && c.id != matchingStart.id).toList();
      state = state.copyWith(commandSequence: newSequence);
      return;
    }

    final newSequence = [...state.commandSequence];
    newSequence.removeAt(index);
    state = state.copyWith(commandSequence: newSequence);
  }

  /// Clear all commands
  void clearCommands() {
    if (state.isRunning) return;

    audioService.playButtonTap();
    hapticService.lightFeedback();

    state = state.copyWith(commandSequence: []);
  }

  /// Move command to different position (reordering)
  void reorderCommands(int oldIndex, int newIndex) {
    if (state.isRunning) return;
    if (oldIndex < 0 || oldIndex >= state.commandSequence.length) return;
    if (newIndex < 0 || newIndex >= state.commandSequence.length) return;

    final commands = [...state.commandSequence];
    final item = commands[oldIndex];

    // If moving a loopStart, move the entire loop block (including loopEnd and inner commands)
    if (item.type == CommandType.loopStart && item.loopId != null) {
      final loopEndIndex = _findMatchingLoopEnd(commands, oldIndex);
      if (loopEndIndex < commands.length) {
        // Extract the entire loop block
        final loopBlock = commands.sublist(oldIndex, loopEndIndex + 1);
        // Remove the loop block
        commands.removeRange(oldIndex, loopEndIndex + 1);
        // Calculate new index (adjust for removed items)
        int adjustedNewIndex = newIndex > oldIndex ? newIndex - (loopEndIndex - oldIndex + 1) : newIndex;
        // Insert the loop block at new position
        commands.insertAll(adjustedNewIndex, loopBlock);
        state = state.copyWith(commandSequence: commands);
        return;
      }
    }

    // If moving a loopEnd, find its matching start and move the entire loop
    if (item.type == CommandType.loopEnd && item.loopId != null) {
      final loopStartIndex = commands.indexWhere((c) =>
        c.type == CommandType.loopStart && c.loopId == item.loopId
      );
      if (loopStartIndex != -1 && loopStartIndex < oldIndex) {
        // Move from loopStart position instead
        reorderCommands(loopStartIndex, newIndex);
        return;
      }
    }

    // Regular command - simple move
    commands.removeAt(oldIndex);
    // Adjust index if moving forward
    if (newIndex > oldIndex) newIndex--;
    commands.insert(newIndex, item);
    state = state.copyWith(commandSequence: commands);
  }

  /// Start executing commands
  Future<void> startExecution() async {
    if (state.commandSequence.isEmpty) return;
    if (state.isRunning) return;

    audioService.playButtonTap();
    hapticService.mediumFeedback();

    state = state.copyWith(
      executionState: ExecutionState.running,
      currentCommandIndex: 0,
      currentPosition: state.level.startPosition,
    );

    await _executeNextCommand();
  }

  /// Execute next command in sequence
  Future<void> _executeNextCommand() async {
    if (state.executionState != ExecutionState.running) return;

    final commands = state.flattenedCommands;

    if (state.currentCommandIndex >= commands.length) {
      // Execution completed but didn't reach goal
      _handleFailure('The robot didn\'t reach the goal! Try again.');
      return;
    }

    final command = commands[state.currentCommandIndex];
    final newPosition = await _applyCommand(command);

    // If command failed (hit obstacle or went off board), newPosition is null
    if (newPosition == null) return;

    // Check if reached goal
    if (newPosition.matches(state.level.goalPosition.x, state.level.goalPosition.y)) {
      _handleSuccess();
      return;
    }

    // Schedule next command
    _executionTimer = Timer(
      const Duration(milliseconds: 600),
      () {
        if (mounted) {
          state = state.copyWith(
            currentCommandIndex: state.currentCommandIndex + 1,
          );
          _executeNextCommand();
        }
      },
    );
  }

  /// Apply a single command to update position
  /// Returns the new position after applying the command
  Future<Position?> _applyCommand(Command command) async {
    Position newPosition = state.currentPosition;

    switch (command.type) {
      case CommandType.move:
        newPosition = newPosition.moveForward();
        await audioService.playMove();
        break;
      case CommandType.turnLeft:
        newPosition = newPosition.turnLeft();
        await audioService.playTurn();
        break;
      case CommandType.turnRight:
        newPosition = newPosition.turnRight();
        await audioService.playTurn();
        break;
      default:
        return null; // Loop commands don't affect position directly
    }

    // Validate new position
    if (!newPosition.isValid(state.level.gridSize)) {
      _handleFailure('Oops! The robot went off the board!');
      return null;
    }

    if (state.level.obstacles.any((obs) => obs.matches(newPosition.x, newPosition.y))) {
      _handleFailure('Oops! The robot hit an obstacle!');
      return null;
    }

    state = state.copyWith(currentPosition: newPosition);
    return newPosition;
  }

  /// Handle successful completion
  Future<void> _handleSuccess() async {
    _executionTimer?.cancel();
    audioService.playSuccess();
    hapticService.successFeedback();

    final stars = state.level.calculateStars(state.commandSequence.length);

    // Save progress
    await progressStorage.saveLevelProgress(levelId, stars);
    await progressStorage.addCommands(state.commandSequence.length);

    state = state.copyWith(
      executionState: ExecutionState.completed,
      stars: stars,
    );
  }

  /// Handle failure
  void _handleFailure(String errorMessage) {
    _executionTimer?.cancel();
    audioService.playError();
    hapticService.heavyFeedback();

    state = state.copyWith(
      executionState: ExecutionState.failed,
      executionError: errorMessage,
      executionErrorIndex: state.currentCommandIndex,
    );
  }

  /// Stop execution
  void stopExecution() {
    _executionTimer?.cancel();
    state = state.copyWith(
      executionState: ExecutionState.idle,
      currentCommandIndex: -1,
      currentPosition: state.level.startPosition,
    );
  }

  /// Reset to initial state
  void reset() {
    _executionTimer?.cancel();
    audioService.playButtonTap();
    state = GameState.initial(state.level);
  }

  /// Advance tutorial step
  void nextTutorialStep() {
    if (state.tutorialStep < 3) {
      state = state.copyWith(tutorialStep: state.tutorialStep + 1);
    } else {
      state = state.copyWith(showTutorial: false);
    }
  }

  /// Skip tutorial
  void skipTutorial() {
    state = state.copyWith(showTutorial: false);
  }

  @override
  void dispose() {
    _executionTimer?.cancel();
    super.dispose();
  }
}

// Fallback level if data fails to load
final _fallbackLevel = Level(
  id: 'fallback',
  title: 'Welcome',
  description: 'Tap the Move button 3 times to reach the flag!',
  gridSize: 4,
  startPosition: Position(x: 0, y: 0, direction: Direction.right),
  goalPosition: Position(x: 3, y: 0),
);
