import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/storage/progress_storage.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/entities/level.dart';
import '../../l10n/app_localizations.dart';
import '../providers/game_provider.dart';
import 'game_screen.dart';

/// Level Select Screen
///
/// Grid of available levels for children to choose from.
/// Shows progress with stars and visual level previews.

class LevelSelectScreen extends ConsumerWidget {
  const LevelSelectScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final levelsAsync = ref.watch(allLevelsProvider);
    final progressStorage = ref.watch(progressStorageProvider);

    // Get progress values
    final totalStars = progressStorage.getTotalStars();
    final completedLevels = progressStorage.getCompletedLevels().length;
    final totalCommands = progressStorage.getTotalCommands();

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(AppTheme.spacingXL),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.primaryColor, AppTheme.primaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      // App Logo/Icon
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(AppTheme.borderRadiusM),
                        ),
                        child: Icon(
                          Icons.smart_toy,
                          size: 36,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                      const SizedBox(width: AppTheme.spacingM),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.of(context)!.appName,
                              style: AppTheme.titleLarge.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              AppLocalizations.of(context)!.appTagline,
                              style: AppTheme.bodyLarge.copyWith(
                                color: Colors.white.withOpacity(0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Progress Summary
            Container(
              margin: const EdgeInsets.all(AppTheme.spacingM),
              padding: const EdgeInsets.all(AppTheme.spacingM),
              decoration: BoxDecoration(
                color: AppTheme.surfaceColor,
                borderRadius: BorderRadius.circular(AppTheme.borderRadiusL),
                boxShadow: AppTheme.softShadow,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatCard(
                    icon: Icons.star,
                    color: AppTheme.warningColor,
                    value: '$totalStars',
                    label: AppLocalizations.of(context)!.stars,
                  ),
                  _buildStatCard(
                    icon: Icons.flag,
                    color: AppTheme.successColor,
                    value: '$completedLevels',
                    label: AppLocalizations.of(context)!.levels,
                  ),
                  _buildStatCard(
                    icon: Icons.code,
                    color: AppTheme.accentColor,
                    value: '$totalCommands',
                    label: AppLocalizations.of(context)!.commands,
                  ),
                ],
              ),
            ),

            // Level Grid
            Expanded(
              child: levelsAsync.when(
                data: (levels) => _buildLevelGrid(context, ref, levels),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => Center(
                  child: Text(
                    AppLocalizations.of(context)!.oopsError,
                    style: AppTheme.bodyLarge,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required Color color,
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: AppTheme.spacingXS),
        Text(
          value,
          style: AppTheme.titleMedium,
        ),
        Text(
          label,
          style: AppTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildLevelGrid(BuildContext context, WidgetRef ref, List<Level> levels) {
    final progressStorage = ref.watch(progressStorageProvider);
    final completedLevels = progressStorage.getCompletedLevels();

    return GridView.builder(
      padding: const EdgeInsets.all(AppTheme.spacingM),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.85,
        crossAxisSpacing: AppTheme.spacingM,
        mainAxisSpacing: AppTheme.spacingM,
      ),
      itemCount: levels.length,
      itemBuilder: (context, index) {
        final level = levels[index];
        // Level is locked if previous level is not completed (except first level)
        final isLocked = index > 0 && !completedLevels.contains(levels[index - 1].id);
        final isCompleted = completedLevels.contains(level.id);
        final stars = isCompleted ? progressStorage.getStarsForLevel(level.id) : 0;

        return _buildLevelCard(
          context,
          level: level,
          isLocked: isLocked,
          isCompleted: isCompleted,
          stars: stars,
        );
      },
    );
  }

  Widget _buildLevelCard(
    BuildContext context, {
    required Level level,
    required bool isLocked,
    required bool isCompleted,
    required int stars,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isLocked
            ? null
            : () => _navigateToLevel(context, level.id),
        borderRadius: BorderRadius.circular(AppTheme.borderRadiusL),
        child: Container(
          decoration: BoxDecoration(
            color: isLocked
                ? AppTheme.backgroundColor
                : AppTheme.surfaceColor,
            borderRadius: BorderRadius.circular(AppTheme.borderRadiusL),
            boxShadow: isLocked ? null : AppTheme.softShadow,
            border: isCompleted
                ? Border.all(
                    color: AppTheme.successColor,
                    width: 3,
                  )
                : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Level Number
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: isLocked
                      ? AppTheme.textSecondary.withOpacity(0.2)
                      : AppTheme.primaryColor.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: isLocked
                      ? Icon(
                          Icons.lock,
                          color: AppTheme.textSecondary,
                          size: 28,
                        )
                      : Text(
                          level.id.split('_').last,
                          style: AppTheme.titleLarge.copyWith(
                            color: AppTheme.primaryColor,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: AppTheme.spacingM),

              // Level Title
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.spacingS,
                ),
                child: Text(
                  level.title,
                  style: AppTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isLocked
                        ? AppTheme.textSecondary
                        : AppTheme.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              const SizedBox(height: AppTheme.spacingS),

              // Stars
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 0; i < 3; i++)
                    Icon(
                      i < stars ? Icons.star : Icons.star_border,
                      color: i < stars
                          ? AppTheme.warningColor
                          : AppTheme.textSecondary.withOpacity(0.3),
                      size: 20,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToLevel(BuildContext context, String levelId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GameScreen(levelId: levelId),
      ),
    );
  }
}

// Provider for all levels
final allLevelsProvider = FutureProvider<List<Level>>((ref) async {
  final repository = ref.read(levelRepositoryProvider);
  return await repository.getAllLevels();
});

