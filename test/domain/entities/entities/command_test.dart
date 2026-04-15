import 'package:codikids/domain/entities/command.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Command', () {
    test('should create move command', () {
      final command = Command.move(id: '1');
      expect(command.type, CommandType.move);
      expect(command.id, '1');
      expect(command.loopCount, isNull);
      expect(command.displayName, 'Move');
    });

    test('should create turn left command', () {
      final command = Command.turnLeft(id: '2');
      expect(command.type, CommandType.turnLeft);
      expect(command.id, '2');
      expect(command.displayName, 'Turn Left');
    });

    test('should create turn right command', () {
      final command = Command.turnRight(id: '3');
      expect(command.type, CommandType.turnRight);
      expect(command.id, '3');
      expect(command.displayName, 'Turn Right');
    });

    test('should create loop start command', () {
      final command = Command.loopStart(id: '4', count: 3, loopId: 'loop1');
      expect(command.type, CommandType.loopStart);
      expect(command.id, '4');
      expect(command.loopCount, 3);
      expect(command.loopId, 'loop1');
      expect(command.displayName, 'Repeat ×3');
    });

    test('should create loop end command', () {
      final command = Command.loopEnd(id: '5', loopId: 'loop1');
      expect(command.type, CommandType.loopEnd);
      expect(command.id, '5');
      expect(command.loopId, 'loop1');
    });

    test('commands with same id should be equal', () {
      final command1 = Command.move(id: '1');
      final command2 = Command.move(id: '1');
      expect(command1, equals(command2));
    });

    test('commands with different ids should not be equal', () {
      final command1 = Command.move(id: '1');
      final command2 = Command.move(id: '2');
      expect(command1, isNot(equals(command2)));
    });
  });

  group('Direction', () {
    test('turnLeft from up should give left', () {
      expect(Direction.up.turnLeft(), Direction.left);
    });

    test('turnLeft from right should give up', () {
      expect(Direction.right.turnLeft(), Direction.up);
    });

    test('turnRight from up should give right', () {
      expect(Direction.up.turnRight(), Direction.right);
    });

    test('turnRight from left should give up', () {
      expect(Direction.left.turnRight(), Direction.up);
    });

    test('four left turns should return to original direction', () {
      var direction = Direction.up;
      for (int i = 0; i < 4; i++) {
        direction = direction.turnLeft();
      }
      expect(direction, Direction.up);
    });

    test('four right turns should return to original direction', () {
      var direction = Direction.up;
      for (int i = 0; i < 4; i++) {
        direction = direction.turnRight();
      }
      expect(direction, Direction.up);
    });
  });
}
