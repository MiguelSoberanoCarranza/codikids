import '../../domain/entities/level.dart';
import '../models/level_model.dart';

/// Level Repository Implementation
///
/// Provides level data. Currently uses hardcoded levels for MVP.
/// In production, this would fetch from a backend or local database.

abstract class LevelRepository {
  Future<List<Level>> getAllLevels();
  Future<Level?> getLevelById(String id);
  Future<Level?> getNextLevel(String currentLevelId);
}

class LevelRepositoryImpl implements LevelRepository {
  static final List<LevelModel> _levels = _buildLevels();

  @override
  Future<List<Level>> getAllLevels() async {
    await Future.delayed(const Duration(milliseconds: 100)); // Simulate async
    return _levels.map((l) => l.toEntity()).toList();
  }

  @override
  Future<Level?> getLevelById(String id) async {
    await Future.delayed(const Duration(milliseconds: 50));
    final model = _levels.firstWhere(
      (l) => l.id == id,
      orElse: () => throw Exception('Level not found: $id'),
    );
    return model.toEntity();
  }

  @override
  Future<Level?> getNextLevel(String currentLevelId) async {
    final currentIndex = _levels.indexWhere((l) => l.id == currentLevelId);
    if (currentIndex == -1 || currentIndex >= _levels.length - 1) {
      return null;
    }
    return _levels[currentIndex + 1].toEntity();
  }

  /// Build all game levels
  static List<LevelModel> _buildLevels() {
    return [
      // Level 1: Simple straight line (tutorial)
      LevelModel(
        id: 'level_1',
        title: 'First Steps',
        description: 'Help the robot reach the flag! Use the Move button.',
        gridSize: 4,
        startPosition: {'x': 0, 'y': 2, 'direction': 'right'},
        goalPosition: {'x': 3, 'y': 2},
        availableCommands: ['move'],
        tutorialStep: 1,
      ),

      // Level 2: Simple turn
      LevelModel(
        id: 'level_2',
        title: 'Learning to Turn',
        description: 'Sometimes you need to turn! Use Turn buttons.',
        gridSize: 4,
        startPosition: {'x': 0, 'y': 0, 'direction': 'right'},
        goalPosition: {'x': 0, 'y': 2},
        availableCommands: ['move', 'turnLeft', 'turnRight'],
        tutorialStep: 2,
      ),

      // Level 3: Simple path with one turn
      LevelModel(
        id: 'level_3',
        title: 'The Corner',
        description: 'Go right, then turn and go down!',
        gridSize: 4,
        startPosition: {'x': 0, 'y': 0, 'direction': 'right'},
        goalPosition: {'x': 3, 'y': 3},
        availableCommands: ['move', 'turnLeft', 'turnRight'],
      ),

      // Level 4: Introduce obstacles
      LevelModel(
        id: 'level_4',
        title: 'Watch Out!',
        description: 'Avoid the rocks! Go around them.',
        gridSize: 5,
        startPosition: {'x': 0, 'y': 2, 'direction': 'right'},
        goalPosition: {'x': 4, 'y': 2},
        obstacles: [
          {'x': 2, 'y': 1},
          {'x': 2, 'y': 2},
          {'x': 2, 'y': 3},
        ],
        availableCommands: ['move', 'turnLeft', 'turnRight'],
        tutorialStep: 3,
      ),

      // Level 5: Loops introduction
      LevelModel(
        id: 'level_5',
        title: 'Loops!',
        description: 'Use Repeat to do something many times!',
        gridSize: 5,
        startPosition: {'x': 0, 'y': 2, 'direction': 'right'},
        goalPosition: {'x': 4, 'y': 2},
        availableCommands: ['move', 'turnLeft', 'turnRight', 'loopStart', 'loopEnd'],
        tutorialStep: 3,
      ),

      // Level 6: Loop with turn
      LevelModel(
        id: 'level_6',
        title: 'Square Dance',
        description: 'Make a square! Move and turn 4 times.',
        gridSize: 5,
        startPosition: {'x': 1, 'y': 1, 'direction': 'right'},
        goalPosition: {'x': 1, 'y': 1},
        availableCommands: ['move', 'turnLeft', 'turnRight', 'loopStart', 'loopEnd'],
        maxCommands: 4, // Can solve with just 4 commands using loop
      ),

      // Level 7: Maze navigation
      LevelModel(
        id: 'level_7',
        title: 'The Maze',
        description: 'Find your way through!',
        gridSize: 6,
        startPosition: {'x': 0, 'y': 0, 'direction': 'right'},
        goalPosition: {'x': 5, 'y': 5},
        obstacles: [
          {'x': 1, 'y': 0},
          {'x': 1, 'y': 1},
          {'x': 3, 'y': 2},
          {'x': 3, 'y': 3},
          {'x': 3, 'y': 4},
          {'x': 4, 'y': 4},
        ],
        availableCommands: ['move', 'turnLeft', 'turnRight'],
      ),

      // Level 8: Efficient loop usage
      LevelModel(
        id: 'level_8',
        title: 'Smart Coding',
        description: 'Can you use a loop to be more efficient?',
        gridSize: 6,
        startPosition: {'x': 0, 'y': 0, 'direction': 'right'},
        goalPosition: {'x': 5, 'y': 5},
        obstacles: [
          {'x': 1, 'y': 1},
          {'x': 2, 'y': 2},
          {'x': 3, 'y': 3},
          {'x': 4, 'y': 4},
        ],
        availableCommands: ['move', 'turnLeft', 'turnRight', 'loopStart', 'loopEnd'],
      ),

      // Level 9: Challenge level
      LevelModel(
        id: 'level_9',
        title: 'The Challenge',
        description: 'Put everything you learned together!',
        gridSize: 6,
        startPosition: {'x': 0, 'y': 2, 'direction': 'right'},
        goalPosition: {'x': 5, 'y': 2},
        obstacles: [
          {'x': 1, 'y': 1},
          {'x': 1, 'y': 3},
          {'x': 2, 'y': 2},
          {'x': 3, 'y': 1},
          {'x': 3, 'y': 3},
          {'x': 4, 'y': 2},
        ],
        availableCommands: ['move', 'turnLeft', 'turnRight', 'loopStart', 'loopEnd'],
        maxCommands: 10,
      ),

      // Level 10: Final mastery
      LevelModel(
        id: 'level_10',
        title: 'Master Coder',
        description: 'You are a coding master! Show off your skills.',
        gridSize: 7,
        startPosition: {'x': 0, 'y': 0, 'direction': 'right'},
        goalPosition: {'x': 6, 'y': 6},
        obstacles: [
          {'x': 1, 'y': 1}, {'x': 1, 'y': 2},
          {'x': 2, 'y': 4}, {'x': 2, 'y': 5},
          {'x': 3, 'y': 1}, {'x': 3, 'y': 3},
          {'x': 4, 'y': 4}, {'x': 4, 'y': 6},
          {'x': 5, 'y': 2}, {'x': 5, 'y': 3},
        ],
        availableCommands: ['move', 'turnLeft', 'turnRight', 'loopStart', 'loopEnd'],
        maxCommands: 15,
      ),
    ];
  }
}
