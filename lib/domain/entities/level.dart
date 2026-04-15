import 'position.dart';
import 'command.dart';

/// Level Entity
///
/// Represents a game level with its configuration,
/// objectives, and available commands.

class Level {
  final String id;
  final String title;
  final String description;
  final int gridSize;
  final Position startPosition;
  final Position goalPosition;
  final List<Position> obstacles;
  final List<CommandType> availableCommands;
  final int? maxCommands;
  final int? tutorialStep; // If this level has a tutorial overlay

  const Level({
    required this.id,
    required this.title,
    required this.description,
    required this.gridSize,
    required this.startPosition,
    required this.goalPosition,
    this.obstacles = const [],
    this.availableCommands = const [
      CommandType.move,
      CommandType.turnLeft,
      CommandType.turnRight,
    ],
    this.maxCommands,
    this.tutorialStep,
  });

  /// Get total number of stars possible for this level
  int get maxStars => 3;

  /// Calculate stars earned based on commands used
  int calculateStars(int commandsUsed) {
    if (commandsUsed <= (optimalCommandCount ?? maxCommands ?? 999)) {
      return 3;
    } else if (commandsUsed <= (optimalCommandCount ?? 0) * 1.5) {
      return 2;
    }
    return 1;
  }

  /// Calculate optimal number of commands for 3 stars
  int? get optimalCommandCount {
    // Simple Manhattan distance calculation as baseline
    final distance =
        (goalPosition.x - startPosition.x).abs() +
        (goalPosition.y - startPosition.y).abs();
    return distance + 1; // +1 for initial direction alignment
  }

  Level copyWith({
    String? id,
    String? title,
    String? description,
    int? gridSize,
    Position? startPosition,
    Position? goalPosition,
    List<Position>? obstacles,
    List<CommandType>? availableCommands,
    int? maxCommands,
    int? tutorialStep,
  }) {
    return Level(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      gridSize: gridSize ?? this.gridSize,
      startPosition: startPosition ?? this.startPosition,
      goalPosition: goalPosition ?? this.goalPosition,
      obstacles: obstacles ?? this.obstacles,
      availableCommands: availableCommands ?? this.availableCommands,
      maxCommands: maxCommands ?? this.maxCommands,
      tutorialStep: tutorialStep ?? this.tutorialStep,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Level && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Level(id: $id, title: $title)';
}
