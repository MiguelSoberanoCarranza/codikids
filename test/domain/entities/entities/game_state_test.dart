import 'package:codikids/domain/entities/command.dart';
import 'package:codikids/domain/entities/game_state.dart';
import 'package:codikids/domain/entities/level.dart';
import 'package:codikids/domain/entities/position.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('GameState', () {
    late Level testLevel;

    setUp(() {
      testLevel = Level(
        id: 'level_1',
        title: 'Test',
        description: 'Test level',
        gridSize: 5,
        startPosition: Position(x: 0, y: 0, direction: Direction.right),
        goalPosition: Position(x: 3, y: 0),
        obstacles: [Position(x: 1, y: 1)],
      );
    });

    test('should create initial state', () {
      final state = GameState.initial(testLevel);
      expect(state.level, testLevel);
      expect(state.commandSequence, isEmpty);
      expect(state.currentPosition, testLevel.startPosition);
      expect(state.currentCommandIndex, -1);
      expect(state.executionState, ExecutionState.idle);
      expect(state.stars, 0);
    });

    test('should show tutorial when level has tutorialStep', () {
      final tutorialLevel = Level(
        id: 'level_1',
        title: 'Tutorial',
        description: 'Tutorial level',
        gridSize: 5,
        startPosition: Position(x: 0, y: 0),
        goalPosition: Position(x: 1, y: 0),
        tutorialStep: 1,
      );
      final state = GameState.initial(tutorialLevel);
      expect(state.showTutorial, isTrue);
      expect(state.tutorialStep, 1);
    });

    test('should not show tutorial when level has no tutorialStep', () {
      final state = GameState.initial(testLevel);
      expect(state.showTutorial, isFalse);
      expect(state.tutorialStep, 0);
    });

    group('state getters', () {
      test('isCompleted returns true for completed state', () {
        final state = GameState(
          level: testLevel,
          currentPosition: testLevel.startPosition,
          executionState: ExecutionState.completed,
        );
        expect(state.isCompleted, isTrue);
        expect(state.isRunning, isFalse);
        expect(state.hasFailed, isFalse);
      });

      test('hasFailed returns true for failed state', () {
        final state = GameState(
          level: testLevel,
          currentPosition: testLevel.startPosition,
          executionState: ExecutionState.failed,
        );
        expect(state.hasFailed, isTrue);
        expect(state.isCompleted, isFalse);
        expect(state.isRunning, isFalse);
      });

      test('isRunning returns true for running state', () {
        final state = GameState(
          level: testLevel,
          currentPosition: testLevel.startPosition,
          executionState: ExecutionState.running,
        );
        expect(state.isRunning, isTrue);
        expect(state.isIdle, isFalse);
      });

      test('isIdle returns true for idle state', () {
        final state = GameState(
          level: testLevel,
          currentPosition: testLevel.startPosition,
          executionState: ExecutionState.idle,
        );
        expect(state.isIdle, isTrue);
        expect(state.isRunning, isFalse);
      });
    });

    group('isGoal', () {
      test('returns true for goal position', () {
        final state = GameState.initial(testLevel);
        expect(state.isGoal(Position(x: 3, y: 0)), isTrue);
      });

      test('returns false for non-goal position', () {
        final state = GameState.initial(testLevel);
        expect(state.isGoal(Position(x: 2, y: 0)), isFalse);
        expect(state.isGoal(Position(x: 3, y: 1)), isFalse);
      });
    });

    group('hasObstacle', () {
      test('returns true for obstacle position', () {
        final state = GameState.initial(testLevel);
        expect(state.hasObstacle(Position(x: 1, y: 1)), isTrue);
      });

      test('returns false for non-obstacle position', () {
        final state = GameState.initial(testLevel);
        expect(state.hasObstacle(Position(x: 0, y: 0)), isFalse);
        expect(state.hasObstacle(Position(x: 2, y: 2)), isFalse);
      });
    });

    group('isValidPosition', () {
      test('returns true for valid, obstacle-free position', () {
        final state = GameState.initial(testLevel);
        expect(state.isValidPosition(Position(x: 0, y: 0)), isTrue);
        expect(state.isValidPosition(Position(x: 2, y: 2)), isTrue);
      });

      test('returns false for out of bounds position', () {
        final state = GameState.initial(testLevel);
        expect(state.isValidPosition(Position(x: -1, y: 0)), isFalse);
        expect(state.isValidPosition(Position(x: 0, y: 5)), isFalse);
      });

      test('returns false for obstacle position', () {
        final state = GameState.initial(testLevel);
        expect(state.isValidPosition(Position(x: 1, y: 1)), isFalse);
      });
    });

    group('flattenedCommands', () {
      test('returns simple commands as-is', () {
        final commands = [
          Command.move(id: '1'),
          Command.move(id: '2'),
        ];
        final state = GameState(
          level: testLevel,
          currentPosition: testLevel.startPosition,
          commandSequence: commands,
        );
        expect(state.flattenedCommands.length, 2);
        expect(state.flattenedCommands[0].type, CommandType.move);
        expect(state.flattenedCommands[1].type, CommandType.move);
      });

      test('expands simple loop correctly', () {
        final loopId = 'loop1';
        final commands = [
          Command.loopStart(id: '1', count: 3, loopId: loopId),
          Command.move(id: '2'),
          Command.loopEnd(id: '3', loopId: loopId),
        ];
        final state = GameState(
          level: testLevel,
          currentPosition: testLevel.startPosition,
          commandSequence: commands,
        );
        expect(state.flattenedCommands.length, 3);
        // All should be move commands (loop expanded)
        expect(state.flattenedCommands.every((c) => c.type == CommandType.move), isTrue);
      });

      test('expands nested loops correctly', () {
        final outerLoop = 'outer';
        final innerLoop = 'inner';
        final commands = [
          Command.loopStart(id: '1', count: 2, loopId: outerLoop),
          Command.loopStart(id: '2', count: 2, loopId: innerLoop),
          Command.move(id: '3'),
          Command.loopEnd(id: '4', loopId: innerLoop),
          Command.loopEnd(id: '5', loopId: outerLoop),
        ];
        final state = GameState(
          level: testLevel,
          currentPosition: testLevel.startPosition,
          commandSequence: commands,
        );
        // 2 * 2 = 4 moves
        expect(state.flattenedCommands.length, 4);
      });

      test('handles empty command sequence', () {
        final state = GameState(
          level: testLevel,
          currentPosition: testLevel.startPosition,
          commandSequence: [],
        );
        expect(state.flattenedCommands, isEmpty);
      });
    });

    test('copyWith creates modified copy', () {
      final state = GameState.initial(testLevel);
      final newCommands = [Command.move(id: '1')];
      final copied = state.copyWith(commandSequence: newCommands);

      expect(copied.level, state.level);
      expect(copied.commandSequence, newCommands);
      expect(copied.currentPosition, state.currentPosition);
    });

    test('toString contains relevant info', () {
      final state = GameState.initial(testLevel);
      final str = state.toString();
      expect(str, contains('level_1'));
      expect(str, contains('idle'));
      expect(str, contains('commands: 0'));
    });
  });
}
