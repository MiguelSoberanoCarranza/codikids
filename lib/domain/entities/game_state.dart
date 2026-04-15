import 'command.dart';
import 'level.dart';
import 'position.dart';

/// Game State Entity
///
/// Represents the current state of an active game session,
/// including the level, command sequence, and execution status.

enum ExecutionState {
  idle, // Waiting for commands
  running, // Executing commands
  paused, // Paused execution
  completed, // Successfully reached goal
  failed, // Failed (hit obstacle or out of bounds)
}

class GameState {
  final Level level;
  final List<Command> commandSequence;
  final Position currentPosition;
  final int currentCommandIndex;
  final ExecutionState executionState;
  final int? executionErrorIndex;
  final String? executionError;
  final int stars;
  final bool showTutorial;
  final int tutorialStep;

  const GameState({
    required this.level,
    this.commandSequence = const [],
    required this.currentPosition,
    this.currentCommandIndex = -1,
    this.executionState = ExecutionState.idle,
    this.executionErrorIndex,
    this.executionError,
    this.stars = 0,
    this.showTutorial = false,
    this.tutorialStep = 0,
  });

  /// Initial state for a level
  factory GameState.initial(Level level) {
    return GameState(
      level: level,
      currentPosition: level.startPosition,
      showTutorial: level.tutorialStep != null,
      tutorialStep: level.tutorialStep ?? 0,
    );
  }

  /// Check if game is in a completed state
  bool get isCompleted => executionState == ExecutionState.completed;

  /// Check if game has failed
  bool get hasFailed => executionState == ExecutionState.failed;

  /// Check if game is running
  bool get isRunning => executionState == ExecutionState.running;

  /// Check if game is idle
  bool get isIdle => executionState == ExecutionState.idle;

  /// Check if a position is the goal
  bool isGoal(Position position) {
    return position.matches(level.goalPosition.x, level.goalPosition.y);
  }

  /// Check if a position has an obstacle
  bool hasObstacle(Position position) {
    return level.obstacles.any((obs) =>
        obs.matches(position.x, position.y));
  }

  /// Check if position is valid and not an obstacle
  bool isValidPosition(Position position) {
    return position.isValid(level.gridSize) && !hasObstacle(position);
  }

  /// Get flattened command list (expand loops)
  List<Command> get flattenedCommands {
    final result = <Command>[];
    final loopStack = <Map<String, dynamic>>[];

    for (int i = 0; i < commandSequence.length; i++) {
      final command = commandSequence[i];

      switch (command.type) {
        case CommandType.loopStart:
          loopStack.add({
            'count': command.loopCount ?? 2,
            'startIndex': i,
            'commands': <Command>[],
          });
          break;

        case CommandType.loopEnd:
          if (loopStack.isNotEmpty) {
            final loop = loopStack.removeLast();
            final commands = loop['commands'] as List<Command>;
            final count = loop['count'] as int;

            // Expand loop: repeat commands 'count' times
            for (int j = 0; j < count; j++) {
              result.addAll(commands);
            }
          }
          break;

        default:
          if (loopStack.isEmpty) {
            result.add(command);
          } else {
            final currentLoop = loopStack.last;
            (currentLoop['commands'] as List<Command>).add(command);
          }
      }
    }

    return result;
  }

  GameState copyWith({
    Level? level,
    List<Command>? commandSequence,
    Position? currentPosition,
    int? currentCommandIndex,
    ExecutionState? executionState,
    int? executionErrorIndex,
    String? executionError,
    int? stars,
    bool? showTutorial,
    int? tutorialStep,
  }) {
    return GameState(
      level: level ?? this.level,
      commandSequence: commandSequence ?? this.commandSequence,
      currentPosition: currentPosition ?? this.currentPosition,
      currentCommandIndex: currentCommandIndex ?? this.currentCommandIndex,
      executionState: executionState ?? this.executionState,
      executionErrorIndex: executionErrorIndex ?? this.executionErrorIndex,
      executionError: executionError ?? this.executionError,
      stars: stars ?? this.stars,
      showTutorial: showTutorial ?? this.showTutorial,
      tutorialStep: tutorialStep ?? this.tutorialStep,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GameState &&
        other.level == level &&
        other.executionState == executionState &&
        other.currentCommandIndex == currentCommandIndex;
  }

  @override
  int get hashCode => Object.hash(level, executionState, currentCommandIndex);

  @override
  String toString() => 'GameState(level: ${level.id}, state: ${executionState.name}, commands: ${commandSequence.length})';
}
