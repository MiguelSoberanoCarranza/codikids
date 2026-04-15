import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../l10n/app_localizations.dart';

/// Level Complete Dialog
///
/// Celebration screen shown when a child successfully completes a level.
/// Displays earned stars and provides options to continue or retry.

class LevelCompleteDialog extends StatelessWidget {
  final int stars;
  final String levelId;
  final VoidCallback onReplay;
  final VoidCallback onNextLevel;
  final VoidCallback onHome;

  const LevelCompleteDialog({
    super.key,
    required this.stars,
    required this.levelId,
    required this.onReplay,
    required this.onNextLevel,
    required this.onHome,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 350),
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(AppTheme.borderRadiusL * 2),
          boxShadow: AppTheme.mediumShadow,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Celebration Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppTheme.spacingXL),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppTheme.successColor,
                    AppTheme.successColor.withGreen(200),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppTheme.borderRadiusL * 2),
                  topRight: Radius.circular(AppTheme.borderRadiusL * 2),
                ),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.celebration,
                    color: Colors.white,
                    size: 64,
                  ),
                  const SizedBox(height: AppTheme.spacingM),
                  Text(
                    l10n.greatJob,
                    style: AppTheme.titleLarge.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: AppTheme.spacingXS),
                  Text(
                    l10n.youCompletedLevel,
                    style: AppTheme.bodyLarge.copyWith(
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),

            // Stars Display
            Padding(
              padding: const EdgeInsets.all(AppTheme.spacingXL),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildStar(1),
                  const SizedBox(width: AppTheme.spacingM),
                  _buildStar(2),
                  const SizedBox(width: AppTheme.spacingM),
                  _buildStar(3),
                ],
              ),
            ),

            // Feedback Text
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.spacingXL,
              ),
              child: Text(
                _getFeedbackText(l10n),
                style: AppTheme.bodyLarge.copyWith(
                  color: AppTheme.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: AppTheme.spacingXL),

            // Action Buttons
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.spacingL,
              ),
              child: Column(
                children: [
                  // Next Level Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton.icon(
                      onPressed: onNextLevel,
                      icon: const Icon(Icons.arrow_forward),
                      label: Text(
                        l10n.nextLevel,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.successColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppTheme.borderRadiusM),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: AppTheme.spacingM),

                  // Secondary Actions
                  Row(
                    children: [
                      // Replay Button
                      Expanded(
                        child: _buildSecondaryButton(
                          icon: Icons.refresh,
                          label: l10n.replay,
                          onTap: onReplay,
                        ),
                      ),
                      const SizedBox(width: AppTheme.spacingM),
                      // Home Button
                      Expanded(
                        child: _buildSecondaryButton(
                          icon: Icons.home,
                          label: l10n.home,
                          onTap: onHome,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppTheme.spacingXL),
          ],
        ),
      ),
    );
  }

  Widget _buildStar(int position) {
    final isEarned = stars >= position;
    return AnimatedContainer(
      duration: Duration(milliseconds: 400 + (position * 100)),
      curve: Curves.elasticOut,
      child: Icon(
        isEarned ? Icons.star_rounded : Icons.star_outline,
        color: isEarned ? AppTheme.warningColor : AppTheme.textSecondary.withOpacity(0.3),
        size: 56,
      ),
    );
  }

  Widget _buildSecondaryButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTheme.borderRadiusM),
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color: AppTheme.backgroundColor,
            borderRadius: BorderRadius.circular(AppTheme.borderRadiusM),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: AppTheme.textSecondary, size: 20),
              const SizedBox(width: AppTheme.spacingXS),
              Text(
                label,
                style: AppTheme.bodyMedium.copyWith(
                  color: AppTheme.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getFeedbackText(AppLocalizations l10n) {
    switch (stars) {
      case 3:
        return l10n.perfectStars;
      case 2:
        return l10n.greatWorkStars;
      case 1:
        return l10n.goodJobStars;
      default:
        return l10n.levelComplete;
    }
  }
}
