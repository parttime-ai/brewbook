/// Start Session Use Case
/// 
/// Application layer use case for starting a tasting session
/// Orchestrates domain services and repositories

import '../entities/tasting_session.dart';
import '../entities/session_status.dart';
import '../repositories/session_repository.dart';

class StartSessionResponse {
  final bool success;
  final TastingSession? session;
  final String? errorMessage;

  const StartSessionResponse({
    required this.success,
    this.session,
    this.errorMessage,
  });

  factory StartSessionResponse.success(TastingSession session) {
    return StartSessionResponse(success: true, session: session);
  }

  factory StartSessionResponse.failure(String errorMessage) {
    return StartSessionResponse(success: false, errorMessage: errorMessage);
  }
}

class StartSessionUseCase {
  final ISessionRepository sessionRepo;

  StartSessionUseCase({required this.sessionRepo});

  Future<StartSessionResponse> execute(String sessionId, String userId) async {
    try {
      // Find session
      final session = await sessionRepo.findById(sessionId);
      if (session == null) {
        return StartSessionResponse.failure('Session not found');
      }

      // Verify user is the host
      if (session.hostId != userId) {
        return StartSessionResponse.failure(
          'Only the session host can start the session',
        );
      }

      // Check if session can be started
      if (session.status != SessionStatus.created) {
        return StartSessionResponse.failure(
          'Session can only be started from created status',
        );
      }

      // Start the session
      final startedSession = session.start();
      final updatedSession = await sessionRepo.update(startedSession);

      return StartSessionResponse.success(updatedSession);
    } catch (e) {
      return StartSessionResponse.failure('Failed to start session: $e');
    }
  }
}

