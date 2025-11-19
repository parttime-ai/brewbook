/// Session Code Generator Domain Service
/// 
/// Generates unique session codes for group sessions
/// Part of the domain layer

import '../value_objects/session_code.dart';
import '../repositories/session_repository.dart';

class SessionCodeGenerator {
  final ISessionRepository repository;

  SessionCodeGenerator(this.repository);

  /// Generate a unique session code
  Future<SessionCode> generateUniqueCode() async {
    SessionCode code;
    int attempts = 0;
    const maxAttempts = 10;

    do {
      code = SessionCode.generate();
      final existing = await repository.findByCode(code.code);
      if (existing == null) {
        return code;
      }
      attempts++;
    } while (attempts < maxAttempts);

    throw StateError(
      'Failed to generate unique session code after $maxAttempts attempts',
    );
  }
}

