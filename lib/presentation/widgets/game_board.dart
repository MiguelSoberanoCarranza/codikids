import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/entities/command.dart';
import '../../domain/entities/level.dart';
import '../../domain/entities/position.dart';

/// Game Board Widget
///
/// Displays the grid-based game board with:
/// - Robot character
/// - Goal flag
/// - Obstacles
/// - Visual feedback during execution

class GameBoard extends StatelessWidget {
  final Level level;
  final Position currentPosition;
  final bool isRunning;

  const GameBoard({
    super.key,
    required this.level,
    required this.currentPosition,
    required this.isRunning,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final availableWidth = screenWidth - (AppTheme.spacingM * 2);
    final cellSize = (availableWidth / level.gridSize).clamp(50.0, 70.0);

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.gridBackground,
        borderRadius: BorderRadius.circular(AppTheme.borderRadiusL),
        boxShadow: AppTheme.softShadow,
      ),
      padding: const EdgeInsets.all(AppTheme.spacingS),
      child: AspectRatio(
        aspectRatio: 1,
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: level.gridSize,
            childAspectRatio: 1,
            crossAxisSpacing: 2,
            mainAxisSpacing: 2,
          ),
          itemCount: level.gridSize * level.gridSize,
          itemBuilder: (context, index) {
            final x = index % level.gridSize;
            final y = index ~/ level.gridSize;
            return _buildCell(x, y, cellSize);
          },
        ),
      ),
    );
  }

  Widget _buildCell(int x, int y, double cellSize) {
    final isRobot = currentPosition.x == x && currentPosition.y == y;
    final isGoal = level.goalPosition.x == x && level.goalPosition.y == y;
    final isObstacle = level.obstacles.any((o) => o.x == x && o.y == y);

    // Alternate cell colors for better visibility
    final isEvenCell = (x + y) % 2 == 0;
    final cellColor = isObstacle
        ? AppTheme.darkSurface
        : isEvenCell
            ? Colors.white
            : const Color(0xFFF5F5F5);

    return Container(
      decoration: BoxDecoration(
        color: cellColor,
        borderRadius: BorderRadius.circular(AppTheme.borderRadiusS),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Goal flag (always show if it's the goal cell)
          if (isGoal)
            _buildGoalFlag(),

          // Robot character
          if (isRobot)
            _buildRobot(),

          // Obstacle
          if (isObstacle)
            _buildObstacle(),
        ],
      ),
    );
  }

  Widget _buildRobot() {
    // Get rotation based on direction
    double rotation = 0;
    switch (currentPosition.direction) {
      case Direction.up:
        rotation = 0;
        break;
      case Direction.right:
        rotation = 90 * 3.14159 / 180;
        break;
      case Direction.down:
        rotation = 180 * 3.14159 / 180;
        break;
      case Direction.left:
        rotation = 270 * 3.14159 / 180;
        break;
    }

    return AnimatedRotation(
      turns: rotation / (2 * 3.14159),
      duration: const Duration(milliseconds: 300),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        width: double.infinity,
        height: double.infinity,
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppTheme.primaryColor,
          borderRadius: BorderRadius.circular(AppTheme.borderRadiusM),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryColor.withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Icon(
            Icons.smart_toy,
            color: Colors.white,
            size: 32,
          ),
        ),
      ),
    );
  }

  Widget _buildGoalFlag() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppTheme.successColor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(AppTheme.borderRadiusM),
        border: Border.all(
          color: AppTheme.successColor,
          width: 2,
        ),
      ),
      child: Center(
        child: Icon(
          Icons.flag,
          color: AppTheme.successColor,
          size: 28,
        ),
      ),
    );
  }

  Widget _buildObstacle() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: AppTheme.textSecondary,
        borderRadius: BorderRadius.circular(AppTheme.borderRadiusS),
      ),
      child: const Center(
        child: Icon(
          Icons.block,
          color: Colors.white54,
          size: 24,
        ),
      ),
    );
  }
}
