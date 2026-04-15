import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../l10n/app_localizations.dart';

/// Game Controls Widget
///
/// Large, child-friendly play and reset buttons.
/// Optimized for touch with minimum 64dp size.

class GameControls extends StatelessWidget {
  final bool isRunning;
  final bool hasCommands;
  final VoidCallback onPlay;
  final VoidCallback onReset;

  const GameControls({
    super.key,
    required this.isRunning,
    required this.hasCommands,
    required this.onPlay,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppTheme.spacingM),
      child: Row(
        children: [
          // Reset Button
          Expanded(
            flex: 1,
            child: _buildControlButton(
              icon: Icons.refresh,
              label: l10n.reset,
              color: AppTheme.textSecondary,
              onTap: isRunning ? null : onReset,
            ),
          ),

          const SizedBox(width: AppTheme.spacingM),

          // Play Button
          Expanded(
            flex: 2,
            child: _buildControlButton(
              icon: isRunning ? Icons.pause : Icons.play_arrow,
              label: isRunning ? l10n.running : l10n.run,
              color: hasCommands ? AppTheme.successColor : AppTheme.textSecondary,
              isLarge: true,
              onTap: (hasCommands && !isRunning) ? onPlay : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required Color color,
    bool isLarge = false,
    VoidCallback? onTap,
  }) {
    final isEnabled = onTap != null;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTheme.borderRadiusL),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: isLarge ? 72 : 64,
          decoration: BoxDecoration(
            color: isEnabled ? color : color.withOpacity(0.3),
            borderRadius: BorderRadius.circular(AppTheme.borderRadiusL),
            boxShadow: isEnabled
                ? [
                    BoxShadow(
                      color: color.withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: Colors.white,
                size: isLarge ? 32 : 28,
              ),
              const SizedBox(width: AppTheme.spacingS),
              Text(
                label,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isLarge ? 20 : 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
