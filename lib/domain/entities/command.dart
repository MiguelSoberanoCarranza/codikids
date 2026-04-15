// Command Entity
//
// Represents a single command that can be executed by the robot.
// Commands are visual blocks that children drag and drop to create sequences.

enum CommandType {
  move,
  turnLeft,
  turnRight,
  loopStart,
  loopEnd,
}

enum Direction {
  up,
  down,
  left,
  right;

  Direction turnLeft() {
    switch (this) {
      case Direction.up:
        return Direction.left;
      case Direction.left:
        return Direction.down;
      case Direction.down:
        return Direction.right;
      case Direction.right:
        return Direction.up;
    }
  }

  Direction turnRight() {
    switch (this) {
      case Direction.up:
        return Direction.right;
      case Direction.right:
        return Direction.down;
      case Direction.down:
        return Direction.left;
      case Direction.left:
        return Direction.up;
    }
  }
}

class Command {
  final String id;
  final CommandType type;
  final int? loopCount; // For loop commands
  final String? loopId; // To match loop start and end

  const Command({
    required this.id,
    required this.type,
    this.loopCount,
    this.loopId,
  });

  /// Create a move forward command
  factory Command.move({required String id}) {
    return Command(id: id, type: CommandType.move);
  }

  /// Create a turn left command
  factory Command.turnLeft({required String id}) {
    return Command(id: id, type: CommandType.turnLeft);
  }

  /// Create a turn right command
  factory Command.turnRight({required String id}) {
    return Command(id: id, type: CommandType.turnRight);
  }

  /// Create a loop start command
  factory Command.loopStart({
    required String id,
    required int count,
    required String loopId,
  }) {
    return Command(
      id: id,
      type: CommandType.loopStart,
      loopCount: count,
      loopId: loopId,
    );
  }

  /// Create a loop end command
  factory Command.loopEnd({
    required String id,
    required String loopId,
  }) {
    return Command(
      id: id,
      type: CommandType.loopEnd,
      loopId: loopId,
    );
  }

  /// Get the display name for the command
  String get displayName {
    switch (type) {
      case CommandType.move:
        return 'Move';
      case CommandType.turnLeft:
        return 'Turn Left';
      case CommandType.turnRight:
        return 'Turn Right';
      case CommandType.loopStart:
        return 'Repeat ×${loopCount ?? 2}';
      case CommandType.loopEnd:
        return 'End Repeat';
    }
  }

  /// Get the icon data for the command
  String get iconData {
    switch (type) {
      case CommandType.move:
        return 'arrow_upward';
      case CommandType.turnLeft:
        return 'rotate_left';
      case CommandType.turnRight:
        return 'rotate_right';
      case CommandType.loopStart:
        return 'loop';
      case CommandType.loopEnd:
        return 'check';
    }
  }

  Command copyWith({
    String? id,
    CommandType? type,
    int? loopCount,
    String? loopId,
  }) {
    return Command(
      id: id ?? this.id,
      type: type ?? this.type,
      loopCount: loopCount ?? this.loopCount,
      loopId: loopId ?? this.loopId,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Command &&
        other.id == id &&
        other.type == type &&
        other.loopCount == loopCount &&
        other.loopId == loopId;
  }

  @override
  int get hashCode => Object.hash(id, type, loopCount, loopId);

  @override
  String toString() => 'Command(id: $id, type: $type, loopCount: $loopCount, loopId: $loopId)';
}
