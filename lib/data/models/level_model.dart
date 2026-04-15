import '../../domain/entities/level.dart';
import '../../domain/entities/position.dart';
import '../../domain/entities/command.dart';

/// Level Model
///
/// Data layer model for Level entities.
/// Handles JSON serialization and deserialization for level data.

class LevelModel {
  final String id;
  final String title;
  final String description;
  final int gridSize;
  final Map<String, dynamic> startPosition;
  final Map<String, int> goalPosition;
  final List<Map<String, int>> obstacles;
  final List<String> availableCommands;
  final int? maxCommands;
  final int? tutorialStep;

  LevelModel({
    required this.id,
    required this.title,
    required this.description,
    required this.gridSize,
    required this.startPosition,
    required this.goalPosition,
    this.obstacles = const [],
    this.availableCommands = const ['move', 'turnLeft', 'turnRight'],
    this.maxCommands,
    this.tutorialStep,
  });

  factory LevelModel.fromJson(Map<String, dynamic> json) {
    return LevelModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      gridSize: json['gridSize'] as int? ?? 5,
      startPosition: Map<String, int>.from(json['startPosition'] as Map),
      goalPosition: Map<String, int>.from(json['goalPosition'] as Map),
      obstacles: (json['obstacles'] as List? ?? [])
          .map((e) => Map<String, int>.from(e as Map))
          .toList(),
      availableCommands: (json['availableCommands'] as List? ?? [])
          .map((e) => e as String)
          .toList(),
      maxCommands: json['maxCommands'] as int?,
      tutorialStep: json['tutorialStep'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'gridSize': gridSize,
      'startPosition': startPosition,
      'goalPosition': goalPosition,
      'obstacles': obstacles,
      'availableCommands': availableCommands,
      'maxCommands': maxCommands,
      'tutorialStep': tutorialStep,
    };
  }

  /// Convert to domain entity
  Level toEntity() {
    // Handle direction which can be String or int
    final directionValue = startPosition['direction'];
    Direction direction;

    if (directionValue is String) {
      direction = Direction.values.firstWhere(
        (d) => d.name == directionValue,
        orElse: () => Direction.up,
      );
    } else if (directionValue is int) {
      // Legacy support: 0=up, 1=down, 2=right, 3=left
      final directions = [Direction.up, Direction.down, Direction.right, Direction.left];
      direction = directionValue >= 0 && directionValue < directions.length
          ? directions[directionValue]
          : Direction.up;
    } else {
      direction = Direction.up;
    }

    return Level(
      id: id,
      title: title,
      description: description,
      gridSize: gridSize,
      startPosition: Position(
        x: (startPosition['x'] as num).toInt(),
        y: (startPosition['y'] as num).toInt(),
        direction: direction,
      ),
      goalPosition: Position(
        x: goalPosition['x']!,
        y: goalPosition['y']!,
      ),
      obstacles: obstacles
          .map((o) => Position(x: o['x']!, y: o['y']!))
          .toList(),
      availableCommands: availableCommands
          .map((c) => CommandType.values.firstWhere(
                (ct) => ct.name == c,
                orElse: () => CommandType.move,
              ))
          .toList(),
      maxCommands: maxCommands,
      tutorialStep: tutorialStep,
    );
  }

  /// Create from domain entity
  factory LevelModel.fromEntity(Level level) {
    return LevelModel(
      id: level.id,
      title: level.title,
      description: level.description,
      gridSize: level.gridSize,
      startPosition: {
        'x': level.startPosition.x,
        'y': level.startPosition.y,
        'direction': level.startPosition.direction.name,
      } as Map<String, dynamic>,
      goalPosition: {
        'x': level.goalPosition.x,
        'y': level.goalPosition.y,
      },
      obstacles: level.obstacles
          .map((o) => {'x': o.x, 'y': o.y})
          .toList(),
      availableCommands: level.availableCommands
          .map((c) => c.name)
          .toList(),
      maxCommands: level.maxCommands,
      tutorialStep: level.tutorialStep,
    );
  }
}
