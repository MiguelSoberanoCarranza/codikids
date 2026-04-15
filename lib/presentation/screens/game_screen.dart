import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/entities/command.dart';
import '../../domain/entities/game_state.dart';
import '../../l10n/app_localizations.dart';
import '../providers/game_provider.dart';
import '../widgets/command_palette.dart';
import '../widgets/game_board.dart';
import '../widgets/command_sequence.dart';
import '../widgets/game_controls.dart';
import '../widgets/level_complete_dialog.dart';
import '../widgets/tutorial_overlay.dart';
import 'level_select_screen.dart';

/// Game Screen
///
/// Main game interface showing the grid, command palette,
/// and execution controls. Mobile-first responsive design.

class GameScreen extends ConsumerStatefulWidget {
  final String levelId;

  const GameScreen({
    super.key,
    required this.levelId,
  });

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize game state after widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(gameStateProvider(widget.levelId).notifier).initialize();
    });
  }

  bool _dialogShown = false;

  @override
  Widget build(BuildContext context) {
    final gameState = ref.watch(gameStateProvider(widget.levelId));
    final isCompleted = gameState.isCompleted;
    final showTutorial = gameState.showTutorial;

    // Show level complete dialog
    if (isCompleted && !_dialogShown && mounted) {
      _dialogShown = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _showCompletionDialog(gameState.stars);
        }
      });
    }

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // Top Bar with Level Info
                _buildAppBar(gameState),

                // Game Board (Grid)
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(AppTheme.spacingM),
                    child: GameBoard(
                      level: gameState.level,
                      currentPosition: gameState.currentPosition,
                      isRunning: gameState.isRunning,
                    ),
                  ),
                ),

                // Command Sequence (Program)
                Expanded(
                  flex: 2,
                  child: CommandSequence(
                    commands: gameState.commandSequence,
                    currentIndex: gameState.currentCommandIndex,
                    isRunning: gameState.isRunning,
                    onRemove: (index) => ref
                        .read(gameStateProvider(widget.levelId).notifier)
                        .removeCommand(index),
                    onReorder: (oldIndex, newIndex) => ref
                        .read(gameStateProvider(widget.levelId).notifier)
                        .reorderCommands(oldIndex, newIndex),
                    onClear: () => ref
                        .read(gameStateProvider(widget.levelId).notifier)
                        .clearCommands(),
                  ),
                ),

                // Command Palette (Available Commands)
                CommandPalette(
                  availableCommands: gameState.level.availableCommands,
                  isEnabled: !gameState.isRunning,
                  onCommandSelected: (command) => _addCommand(command),
                ),

                // Game Controls (Play, Reset)
                GameControls(
                  isRunning: gameState.isRunning,
                  hasCommands: gameState.commandSequence.isNotEmpty,
                  onPlay: () => ref
                      .read(gameStateProvider(widget.levelId).notifier)
                      .startExecution(),
                  onReset: () => ref
                      .read(gameStateProvider(widget.levelId).notifier)
                      .reset(),
                ),

                const SizedBox(height: AppTheme.spacingM),
              ],
            ),

            // Tutorial Overlay
            if (showTutorial)
              TutorialOverlay(
                step: gameState.tutorialStep,
                onNext: () => ref
                    .read(gameStateProvider(widget.levelId).notifier)
                    .nextTutorialStep(),
                onSkip: () => ref
                    .read(gameStateProvider(widget.levelId).notifier)
                    .skipTutorial(),
              ),

            // Error Snackbar
            if (gameState.hasFailed && gameState.executionError != null)
              _buildErrorOverlay(gameState.executionError!),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(GameState gameState) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacingM,
        vertical: AppTheme.spacingS,
      ),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        boxShadow: AppTheme.softShadow,
      ),
      child: Row(
        children: [
          // Back Button
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, size: 24),
            onPressed: () => Navigator.pop(context),
          ),

          // Level Title
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  gameState.level.title,
                  style: AppTheme.titleSmall,
                ),
                Text(
                  '${AppLocalizations.of(context)!.level} ${gameState.level.id.split('_').last}',
                  style: AppTheme.bodySmall,
                ),
              ],
            ),
          ),

          // Command Count
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTheme.spacingM,
              vertical: AppTheme.spacingXS,
            ),
            decoration: BoxDecoration(
              color: AppTheme.primaryLight,
              borderRadius: BorderRadius.circular(AppTheme.borderRadiusM),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.code,
                  size: 18,
                  color: AppTheme.primaryColor,
                ),
                const SizedBox(width: AppTheme.spacingXS),
                Text(
                  '${gameState.commandSequence.length}',
                  style: AppTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorOverlay(String error) {
    return Positioned(
      top: 80,
      left: AppTheme.spacingM,
      right: AppTheme.spacingM,
      child: Container(
        padding: const EdgeInsets.all(AppTheme.spacingM),
        decoration: BoxDecoration(
          color: AppTheme.secondaryColor,
          borderRadius: BorderRadius.circular(AppTheme.borderRadiusM),
          boxShadow: AppTheme.mediumShadow,
        ),
        child: Row(
          children: [
            const Icon(
              Icons.error_outline,
              color: Colors.white,
              size: 28,
            ),
            const SizedBox(width: AppTheme.spacingM),
            Expanded(
              child: Text(
                error,
                style: AppTheme.bodyMedium.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: () => ref
                  .read(gameStateProvider(widget.levelId).notifier)
                  .stopExecution(),
            ),
          ],
        ),
      ),
    );
  }

  void _addCommand(CommandType type) {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    Command command;

    switch (type) {
      case CommandType.move:
        command = Command.move(id: id);
        break;
      case CommandType.turnLeft:
        command = Command.turnLeft(id: id);
        break;
      case CommandType.turnRight:
        command = Command.turnRight(id: id);
        break;
      case CommandType.loopStart:
        // For MVP, default to 2 iterations
        command = Command.loopStart(id: id, count: 2, loopId: id);
        break;
      case CommandType.loopEnd:
        // Loop end - use a unique id but same loopId will be set by provider
        command = Command.loopEnd(id: id, loopId: 'loop_${id}');
        break;
    }

    ref.read(gameStateProvider(widget.levelId).notifier).addCommand(command);
  }

  void _resetDialogFlag() {
    _dialogShown = false;
  }

  void _showCompletionDialog(int stars) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => LevelCompleteDialog(
        stars: stars,
        levelId: widget.levelId,
        onReplay: () {
          Navigator.pop(context);
          _resetDialogFlag();
          ref.read(gameStateProvider(widget.levelId).notifier).reset();
        },
        onNextLevel: () {
          Navigator.pop(context);
          _resetDialogFlag();
          // Navigate to next level
          final levels = ref.read(allLevelsProvider).value ?? [];
          final currentIndex = levels.indexWhere((l) => l.id == widget.levelId);
          if (currentIndex != -1 && currentIndex < levels.length - 1) {
            final nextLevel = levels[currentIndex + 1];
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => GameScreen(levelId: nextLevel.id),
              ),
            );
          } else {
            // No more levels, go back to level select
            Navigator.pop(context);
          }
        },
        onHome: () {
          Navigator.pop(context);
          _resetDialogFlag();
          Navigator.pop(context);
        },
      ),
    );
  }
}
