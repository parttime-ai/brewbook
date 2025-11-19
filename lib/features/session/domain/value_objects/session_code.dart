/// Session Code Value Object
/// 
/// Represents a unique session code for joining group sessions
/// Immutable value object

class SessionCode {
  final String code;
  final DateTime? expiresAt;

  SessionCode({
    required this.code,
    this.expiresAt,
  }) : assert(code.isNotEmpty, 'Session code cannot be empty');

  bool isValid() {
    if (expiresAt != null && DateTime.now().isAfter(expiresAt!)) {
      return false;
    }
    return code.isNotEmpty;
  }

  static SessionCode generate() {
    // Generate a unique code (e.g., "ETH-2024" format)
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final random = (timestamp % 10000).toString().padLeft(4, '0');
    final prefix = _generatePrefix();
    return SessionCode(
      code: '$prefix-$random',
      expiresAt: DateTime.now().add(const Duration(days: 7)),
    );
  }

  static String _generatePrefix() {
    // Generate a 3-letter prefix
    const letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    final random = DateTime.now().millisecondsSinceEpoch;
    return String.fromCharCodes([
      letters.codeUnitAt(random % 26),
      letters.codeUnitAt((random ~/ 26) % 26),
      letters.codeUnitAt((random ~/ 676) % 26),
    ]);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SessionCode &&
          runtimeType == other.runtimeType &&
          code == other.code;

  @override
  int get hashCode => code.hashCode;

  @override
  String toString() => code;
}

