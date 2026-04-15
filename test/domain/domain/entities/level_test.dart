import 'package:codikids/domain/entities/command.dart';
import 'package:codikids/domain/entities/level.dart';
import 'package:codikids/domain/entities/position.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Level', () {
    late Level basicLevel;

    setUp(() {
      basicLevel = Level(
        id: 'level_1',
        title: 'Test Level',
        description: 'A test level',
        gridSize: 5,
        startPosition: Position(x: 0, y: 0, direction: Direction.right),
        goalPosition: Position(x: 3, y: 0),
      );
    });

    test('should create level with required fields', () {
      expect(basicLevel.id, 'level_1');
      expect(basicLevel.title, 'Test Level');
      expect(basicLevel.description, 'A test level');
      expect(basicLevel.gridSize, 5);
      expect(basicLevel.startPosition.x, 0);
      expect(basicLevel.goalPosition.x, 3);
    });

    test('should have default available commands', () {
      expect(basicLevel.availableCommands, contains(CommandType.move));
      expect(basicLevel.availableCommands, contains(CommandType.turnLeft));
      expect(basicLevel.availableCommands, contains(CommandType.turnRight));
    });

    test('should have empty obstacles by default', () {
      expect(basicLevel.obstacles, isEmpty);
    });

    test('maxStars should always be 3', () {
      expect(basicLevel.maxStars, 3);
    });

    group('optimalCommandCount', () {
      test('calculates correctly for straight line', () {
        // Start (0,0) to Goal (3,0) = distance 3
        // +1 for initial direction = 4
        expect(basicLevel.optimalCommandCount, 4);
      });

      test('calculates correctly for diagonal', () {
        final level = Level(
          id: 'level_2',
          title: 'Diagonal',
          description: 'A diagonal level',
          gridSize: 5,
          startPosition: Position(x: 0, y: 0),
          goalPosition: Position(x: 3, y: 3),
        );
        // Distance = 3 + 3 = 6, +1 = 7
        expect(level.optimalCommandCount, 7);
      });
    });

    group('calculateStars', () {
      test('3 stars for optimal command count', () {
        // Distance is 3, optimal is 4
        expect(basicLevel.calculateStars(4), 3);
      });

      test('2 stars for within 1.5x optimal', () {
        // Optimal is 4, 1.5x is 6
        expect(basicLevel.calculateStars(5), 2);
        expect(basicLevel.calculateStars(6), 2);
      });

      test('1 star for more than 1.5x optimal', () {
        expect(basicLevel.calculateStars(7), 1);
        expect(basicLevel.calculateStars(10), 1);
      });

      test('3 stars when within optimal commands', () {
        // Distance is 2, optimal is 3 (2 + 1 for direction)
        final level = Level(
          id: 'level_3',
          title: 'Limited',
          description: 'A limited level',
          gridSize: 5,
          startPosition: Position(x: 0, y: 0, direction: Direction.right),
          goalPosition: Position(x: 2, y: 0),
        );
        // Using 3 commands should give 3 stars (optimal)
        expect(level.calculateStars(3), 3);
      });
    });

    test('copyWith creates modified copy', () {
      final copied = basicLevel.copyWith(title: 'New Title');
      expect(copied.id, basicLevel.id);
      expect(copied.title, 'New Title');
      expect(copied.description, basicLevel.description);
    });

    test('levels with same id are equal', () {
      final level1 = Level(
        id: 'level_1',
        title: 'Title 1',
        description: 'Desc 1',
        gridSize: 5,
        startPosition: Position(x: 0, y: 0),
        goalPosition: Position(x: 1, y: 1),
      );
      final level2 = Level(
        id: 'level_1',
        title: 'Title 2',
        description: 'Desc 2',
        gridSize: 10,
        startPosition: Position(x: 5, y: 5),
        goalPosition: Position(x: 8, y: 8),
      );
      expect(level1, equals(level2));
    });

    test('levels with different ids are not equal', () {
      final level1 = Level(
        id: 'level_1',
        title: 'Same',
        description: 'Same',
        gridSize: 5,
        startPosition: Position(x: 0, y: 0),
        goalPosition: Position(x: 1, y: 1),
      );
      final level2 = Level(
        id: 'level_2',
        title: 'Same',
        description: 'Same',
        gridSize: 5,
        startPosition: Position(x: 0, y: 0),
        goalPosition: Position(x: 1, y: 1),
      );
      expect(level1, isNot(equals(level2)));
    });
  });
}
