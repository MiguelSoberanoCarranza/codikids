import 'package:codikids/domain/entities/command.dart';
import 'package:codikids/domain/entities/position.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Position', () {
    test('should create initial position', () {
      final position = Position.initial();
      expect(position.x, 0);
      expect(position.y, 0);
      expect(position.direction, Direction.right);
    });

    test('should create position at specific coordinates', () {
      final position = Position.at(3, 4, direction: Direction.down);
      expect(position.x, 3);
      expect(position.y, 4);
      expect(position.direction, Direction.down);
    });

    group('moveForward', () {
      test('moving up decreases y', () {
        final position = Position(x: 2, y: 2, direction: Direction.up);
        final newPosition = position.moveForward();
        expect(newPosition.x, 2);
        expect(newPosition.y, 1);
        expect(newPosition.direction, Direction.up);
      });

      test('moving down increases y', () {
        final position = Position(x: 2, y: 2, direction: Direction.down);
        final newPosition = position.moveForward();
        expect(newPosition.x, 2);
        expect(newPosition.y, 3);
        expect(newPosition.direction, Direction.down);
      });

      test('moving left decreases x', () {
        final position = Position(x: 2, y: 2, direction: Direction.left);
        final newPosition = position.moveForward();
        expect(newPosition.x, 1);
        expect(newPosition.y, 2);
        expect(newPosition.direction, Direction.left);
      });

      test('moving right increases x', () {
        final position = Position(x: 2, y: 2, direction: Direction.right);
        final newPosition = position.moveForward();
        expect(newPosition.x, 3);
        expect(newPosition.y, 2);
        expect(newPosition.direction, Direction.right);
      });
    });

    group('turn', () {
      test('turnLeft changes direction only', () {
        final position = Position(x: 2, y: 2, direction: Direction.up);
        final newPosition = position.turnLeft();
        expect(newPosition.x, 2);
        expect(newPosition.y, 2);
        expect(newPosition.direction, Direction.left);
      });

      test('turnRight changes direction only', () {
        final position = Position(x: 2, y: 2, direction: Direction.up);
        final newPosition = position.turnRight();
        expect(newPosition.x, 2);
        expect(newPosition.y, 2);
        expect(newPosition.direction, Direction.right);
      });
    });

    group('isValid', () {
      test('position within bounds is valid', () {
        final position = Position(x: 2, y: 2);
        expect(position.isValid(5), isTrue);
      });

      test('position at boundary is valid', () {
        final position = Position(x: 4, y: 4);
        expect(position.isValid(5), isTrue);
      });

      test('position with negative x is invalid', () {
        final position = Position(x: -1, y: 2);
        expect(position.isValid(5), isFalse);
      });

      test('position with negative y is invalid', () {
        final position = Position(x: 2, y: -1);
        expect(position.isValid(5), isFalse);
      });

      test('position at x = gridSize is invalid', () {
        final position = Position(x: 5, y: 2);
        expect(position.isValid(5), isFalse);
      });

      test('position at y = gridSize is invalid', () {
        final position = Position(x: 2, y: 5);
        expect(position.isValid(5), isFalse);
      });
    });

    group('matches', () {
      test('should match same coordinates', () {
        final position = Position(x: 3, y: 4);
        expect(position.matches(3, 4), isTrue);
      });

      test('should not match different coordinates', () {
        final position = Position(x: 3, y: 4);
        expect(position.matches(3, 5), isFalse);
        expect(position.matches(4, 4), isFalse);
      });
    });

    test('positions with same coordinates and direction are equal', () {
      final position1 = Position(x: 2, y: 3, direction: Direction.up);
      final position2 = Position(x: 2, y: 3, direction: Direction.up);
      expect(position1, equals(position2));
    });

    test('positions with different direction are not equal', () {
      final position1 = Position(x: 2, y: 3, direction: Direction.up);
      final position2 = Position(x: 2, y: 3, direction: Direction.down);
      expect(position1, isNot(equals(position2)));
    });
  });
}
