import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/entities/command.dart';
import '../../l10n/app_localizations.dart';

/// Command Palette Widget
///
/// Displays available command buttons that children can tap
/// to add commands to their sequence. Large touch targets
/// optimized for small fingers.

class CommandPalette extends StatelessWidget {
  final List<CommandType> availableCommands;
  final bool isEnabled;
  final Function(CommandType) onCommandSelected;

  const CommandPalette({
    super.key,
    required this.availableCommands,
    required this.isEnabled,
    required this.onCommandSelected,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
          // Label
          Padding(
            padding: const EdgeInsets.only(bottom: AppTheme.spacingS),
            child: Text(
              l10n.commands,
              style: AppTheme.titleSmall.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
          ),

          // Command Buttons
          Wrap(
            spacing: AppTheme.spacingM,
            runSpacing: AppTheme.spacingM,
            children: availableCommands.map((type) {
              return _buildCommandButton(type, l10n);
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCommandButton(CommandType type, AppLocalizations l10n) {
    final config = _getCommandConfig(type, l10n);

    return AnimatedOpacity(
      opacity: isEnabled ? 1.0 : 0.5,
      duration: const Duration(milliseconds: 200),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isEnabled ? () => onCommandSelected(type) : null,
          borderRadius: BorderRadius.circular(AppTheme.borderRadiusM),
          child: Container(
            width: AppTheme.buttonSize,
            height: AppTheme.buttonSize,
            decoration: BoxDecoration(
              color: config.backgroundColor,
              borderRadius: BorderRadius.circular(AppTheme.borderRadiusM),
              boxShadow: isEnabled ? AppTheme.softShadow : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  config.icon,
                  color: Colors.white,
                  size: AppTheme.iconSize,
                ),
                const SizedBox(height: 4),
                Text(
                  config.label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _CommandConfig _getCommandConfig(CommandType type, AppLocalizations l10n) {
    switch (type) {
      case CommandType.move:
        return _CommandConfig(
          icon: Icons.arrow_upward,
          label: l10n.cmdMove,
          backgroundColor: AppTheme.moveColor,
        );
      case CommandType.turnLeft:
        return _CommandConfig(
          icon: Icons.rotate_left,
          label: l10n.cmdLeft,
          backgroundColor: AppTheme.turnLeftColor,
        );
      case CommandType.turnRight:
        return _CommandConfig(
          icon: Icons.rotate_right,
          label: l10n.cmdRight,
          backgroundColor: AppTheme.turnRightColor,
        );
      case CommandType.loopStart:
        return _CommandConfig(
          icon: Icons.loop,
          label: l10n.cmdRepeat,
          backgroundColor: AppTheme.loopColor,
        );
      case CommandType.loopEnd:
        return _CommandConfig(
          icon: Icons.check,
          label: l10n.cmdEnd,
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
