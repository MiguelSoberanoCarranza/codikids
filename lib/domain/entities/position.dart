import 'command.dart';

/// Position Entity
///
/// Represents the robot's position on the grid including its
/// x, y coordinates and facing direction.

class Position {
  final int x;
  final int y;
  final Direction direction;

  const Position({
    required this.x,
    required this.y,
    this.direction = Direction.up,
  });

  /// Default starting position (top-left corner, facing right)
  factory Position.initial() {
    return const Position(x: 0, y: 0, direction: Direction.right);
  }

  /// Create a position at specific coordinates
  factory Position.at(int x, int y, {Direction direction = Direction.up}) {
    return Position(x: x, y: y, direction: direction);
  }

  /// Move forward in the current direction
  Position moveForward() {
    switch (direction) {
      case Direction.up:
        return Position(x: x, y: y - 1, direction: direction);
      case Direction.down:
        return Position(x: x, y: y + 1, direction: direction);
      case Direction.left:
        return Position(x: x - 1, y: y, direction: direction);
      case Direction.right:
        return Position(x: x + 1, y: y, direction: direction);
    }
  }

  /// Turn left
  Position turnLeft() {
    return Position(
      x: x,
      y: y,
      direction: direction.turnLeft(),
    );
  }

  /// Turn right
  Position turnRight() {
    return Position(
      x: x,
      y: y,
      direction: direction.turnRight(),
    );
  }

  /// Check if position is within grid bounds
  bool isValid(int gridSize) {
    return x >= 0 && x < gridSize && y >= 0 && y < gridSize;
  }

  /// Check if this position matches another (ignoring direction)
  bool matches(int targetX, int targetY) {
    return x == targetX && y == targetY;
  }

  Position copyWith({
    int? x,
    int? y,
    Direction? direction,
  }) {
    return Position(
      x: x ?? this.x,
      y: y ?? this.y,
      direction: direction ?? this.direction,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Position &&
        other.x == x &&
        other.y == y &&
        other.direction == direction;
  }

  @override
  int get hashCode => Object.hash(x, y, direction);

  @override
  String toString() => 'Position(x: $x, y: $y, direction: ${direction.name})';
}
