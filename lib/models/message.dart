/// Represents a single message exchanged with the robot.
class Message {
  final String text;
  final DateTime timestamp;

  /// [isSent] is true for commands sent to the robot, false for replies from it.
  final bool isSent;

  Message({
    required this.text,
    required this.timestamp,
    this.isSent = true,
  });
}
