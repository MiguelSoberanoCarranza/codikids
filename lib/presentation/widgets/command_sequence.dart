import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/entities/command.dart';

/// Command Sequence Widget
///
/// Displays the current sequence of commands as visual blocks.
/// Shows which command is currently executing.
/// Supports reordering and deletion.

class CommandSequence extends StatelessWidget {
  final List<Command> commands;
  final int currentIndex;
  final bool isRunning;
  final Function(int) onRemove;
  final Function(int, int) onReorder;
  final VoidCallback onClear;

  const CommandSequence({
    super.key,
    required this.commands,
    required this.currentIndex,
    required this.isRunning,
    required this.onRemove,
    required this.onReorder,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppTheme.spacingM),
      padding: const EdgeInsets.all(AppTheme.spacingM),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.borderRadiusL),
        boxShadow: AppTheme.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with title and clear button
          Row(
            children: [
              Text(
                'Your Program',
                style: AppTheme.titleSmall.copyWith(
                  color: AppTheme.textSecondary,
                ),
              ),
              const Spacer(),
              if (commands.isNotEmpty && !isRunning)
                TextButton.icon(
                  onPressed: onClear,
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: const Text('Clear'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppTheme.textSecondary,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                ),
            ],
          ),

          const SizedBox(height: AppTheme.spacingS),

          // Command blocks
          Expanded(
            child: commands.isEmpty
                ? _buildEmptyState()
                : ReorderableListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: commands.length,
                    onReorder: (oldIndex, newIndex) {
                      if (!isRunning) {
                        onReorder(oldIndex, newIndex);
                      }
                    },
                    key: Key('command-list'),
                    itemBuilder: (context, index) {
                      return SizedBox(
                        key: ValueKey('command-${commands[index].id}-$index'),
                        width: 80,
                        child: _buildCommandBlock(context, commands[index], index),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor,
        borderRadius: BorderRadius.circular(AppTheme.borderRadiusM),
        border: Border.all(
          color: AppTheme.primaryLight,
          width: 2,
          style: BorderStyle.solid,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.touch_app,
              color: AppTheme.primaryLight,
              size: 32,
            ),
            const SizedBox(height: AppTheme.spacingS),
            Text(
              'Tap commands above!',
              style: AppTheme.bodyMedium.copyWith(
                color: AppTheme.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCommandBlock(BuildContext context, Command command, int index) {
    final isCurrent = isRunning && index == currentIndex;
    final isPast = isRunning && index < currentIndex;
    final config = _getCommandConfig(command.type);

    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: AppTheme.spacingS),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isRunning ? null : () => onRemove(index),
          borderRadius: BorderRadius.circular(AppTheme.borderRadiusM),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            decoration: BoxDecoration(
              color: isCurrent
                  ? config.backgroundColor
                  : isPast
                      ? config.backgroundColor.withOpacity(0.3)
                      : config.backgroundColor,
              borderRadius: BorderRadius.circular(AppTheme.borderRadiusM),
              border: isCurrent
                  ? Border.all(color: Colors.white, width: 3)
                  : null,
              boxShadow: isCurrent
                  ? [
                      BoxShadow(
                        color: config.backgroundColor.withOpacity(0.5),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ]
                  : AppTheme.softShadow,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  config.icon,
                  color: Colors.white,
                  size: 24,
                ),
                const SizedBox(height: 4),
                Text(
                  command.type == CommandType.loopStart
                      ? '×${command.loopCount ?? 2}'
                      : config.label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (!isRunning)
                  const Icon(
                    Icons.close,
                    color: Colors.white54,
                    size: 16,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _CommandConfig _getCommandConfig(CommandType type) {
    switch (type) {
      case CommandType.move:
        return _CommandConfig(
          icon: Icons.arrow_upward,
          label: 'Move',
          backgroundColor: AppTheme.moveColor,
        );
      case CommandType.turnLeft:
        return _CommandConfig(
          icon: Icons.rotate_left,
          label: 'Turn',
          backgroundColor: AppTheme.turnLeftColor,
        );
      case CommandType.turnRight:
        return _CommandConfig(
          icon: Icons.rotate_right,
          label: 'Turn',
          backgroundColor: AppTheme.turnRightColor,
        );
      case CommandType.loopStart:
        return _CommandConfig(
          icon: Icons.loop,
          label: 'Repeat',
          backgroundColor: AppTheme.loopColor,
        );
      case CommandType.loopEnd:
        return _CommandConfig(
          icon: Icons.check,
          label: 'End',
          backgroundColor: AppTheme.deleteColor,
        );
    }
  }
}

class _CommandConfig {
  final IconData icon;
  final String label;
  final Color backgroundColor;

  _CommandConfig({
    required this.icon,
    required this.label,
    required this.backgroundColor,
  });
}
