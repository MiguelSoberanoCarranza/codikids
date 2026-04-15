import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../l10n/app_localizations.dart';

/// Tutorial Overlay Widget
///
/// Guides children through their first levels with visual
/// explanations of game mechanics.

class TutorialOverlay extends StatelessWidget {
  final int step;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  const TutorialOverlay({
    super.key,
    required this.step,
    required this.onNext,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      color: Colors.black54,
      child: SafeArea(
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(AppTheme.spacingXL),
            padding: const EdgeInsets.all(AppTheme.spacingXL),
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor,
              borderRadius: BorderRadius.circular(AppTheme.borderRadiusL * 2),
              boxShadow: AppTheme.mediumShadow,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Step Indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (int i = 0; i < 5; i++)
                      Container(
                        width: 8,
                        height: 8,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: i == step
                              ? AppTheme.primaryColor
                              : AppTheme.primaryLight,
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: AppTheme.spacingXL),

                // Tutorial Content based on step
                _buildStepContent(context),

                const SizedBox(height: AppTheme.spacingXL),

                // Action Buttons
                Row(
                  children: [
                    // Skip Button
                    TextButton(
                      onPressed: onSkip,
                      child: Text(
                        l10n.skipTutorial,
                        style: AppTheme.bodyMedium.copyWith(
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ),
                    const Spacer(),
                    // Next Button
                    ElevatedButton.icon(
                      onPressed: onNext,
                      icon: Icon(
                        step < 4 ? Icons.arrow_forward : Icons.check,
                      ),
                      label: Text(step < 4 ? l10n.next : l10n.gotIt),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppTheme.spacingL,
                          vertical: AppTheme.spacingM,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppTheme.borderRadiusM),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    switch (step) {
      case 0:
        return _buildStep(
          icon: Icons.smart_toy,
          iconColor: AppTheme.primaryColor,
          title: l10n.meetRobotTitle,
          description: l10n.meetRobotDesc,
        );
      case 1:
        return _buildStep(
          icon: Icons.touch_app,
          iconColor: AppTheme.moveColor,
          title: l10n.addCommandsTitle,
          description: l10n.addCommandsDesc,
        );
      case 2:
        return _buildStep(
          icon: Icons.play_arrow,
          iconColor: AppTheme.successColor,
          title: l10n.pressPlayTitle,
          description: l10n.pressPlayDesc,
        );
      case 3:
        return _buildStep(
          icon: Icons.repeat,
          iconColor: AppTheme.primaryColor,
          title: l10n.loopsTitle,
          description: l10n.loopsDesc,
        );
      case 4:
        return _buildStep(
          icon: Icons.code,
          iconColor: AppTheme.moveColor,
          title: l10n.loopHowToTitle,
          description: l10n.loopHowToDesc,
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildStep({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String description,
  }) {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 56,
            color: iconColor,
          ),
        ),
        const SizedBox(height: AppTheme.spacingXL),
        Text(
          title,
          style: AppTheme.titleMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppTheme.spacingM),
        Text(
          description,
          style: AppTheme.bodyLarge.copyWith(
            color: AppTheme.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
