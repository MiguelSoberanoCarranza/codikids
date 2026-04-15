// App Constants for CodiKids
//
// Centralized constants for the application to ensure consistency
// across all components.

class AppConstants {
  // Grid configuration
  static const int gridSize = 5;
  static const double cellSize = 60.0;
  static const double gridPadding = 16.0;

  // Animation durations
  static const Duration moveAnimationDuration = Duration(milliseconds: 500);
  static const Duration rotationAnimationDuration = Duration(milliseconds: 300);
  static const Duration feedbackDelay = Duration(milliseconds: 200);

  // Command limits for child-friendly experience
  static const int maxCommandsPerLevel = 10;
  static const int maxLoopIterations = 5;

  // Audio assets
  static const String soundMove = 'sounds/move.wav';
  static const String soundTurn = 'sounds/turn.ogg';
  static const String soundSuccess = 'sounds/success.ogg';
  static const String soundError = 'sounds/error.ogg';
  static const String soundButtonTap = 'sounds/button_tap.wav';

  // Image assets
  static const String robotUp = 'assets/images/robot_up.png';
  static const String robotDown = 'assets/images/robot_down.png';
  static const String robotLeft = 'assets/images/robot_left.png';
  static const String robotRight = 'assets/images/robot_right.png';
  static const String goalImage = 'assets/images/goal.png';
  static const String obstacleImage = 'assets/images/obstacle.png';

  // Prevent instantiation
  AppConstants._();
}
