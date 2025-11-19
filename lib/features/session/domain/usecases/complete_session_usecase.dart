/// Complete Session Use Case
/// 
/// Application layer use case for completing a tasting session
/// Orchestrates domain services and repositories

import '../entities/tasting_session.dart';
import '../entities/session_status.dart';
import '../repositories/session_repository.dart';
import '../../../tasting/domain/repositories/tasting_note_repository.dart';

class CompleteSessionResponse {
  final bool success;
  final TastingSession? session;
  final String? errorMessage;

  const CompleteSessionResponse({
    required this.success,
    this.session,
    this.errorMessage,
  });

  factory CompleteSessionResponse.success(TastingSession session) {
    return CompleteSessionResponse(success: true, session: session);
  }

  factory CompleteSessionResponse.failure(String errorMessage) {
    return CompleteSessionResponse(success: false, errorMessage: errorMessage);
  }
}

class CompleteSessionUseCase {
  final ISessionRepository sessionRepo;
  final ITastingNoteRepository noteRepo;

  CompleteSessionUseCase({
    required this.sessionRepo,
    required this.noteRepo,
  });

  Future<CompleteSessionResponse> execute(
    String sessionId,
    String userId,
  ) async {
    try {
      // Find session
      final session = await sessionRepo.findById(sessionId);
      if (session == null) {
        return CompleteSessionResponse.failure('Session not found');
      }

      // Verify user is the host
      if (session.hostId != userId) {
        return CompleteSessionResponse.failure(
          'Only the session host can complete the session',
        );
      }

      // Check if session can be completed
      if (session.status != SessionStatus.inProgress) {
        return CompleteSessionResponse.failure(
          'Session can only be completed from in-progress status',
        );
      }

      // Verify all notes are complete (optional check)
      // final notes = await noteRepo.findBySession(sessionId);
      // TODO: Add validation that all participants have completed notes

      // Complete the session
      final completedSession = session.finish();
      final updatedSession = await sessionRepo.update(completedSession);

      return CompleteSessionResponse.success(updatedSession);
    } catch (e) {
      return CompleteSessionResponse.failure('Failed to complete session: $e');
    }
  }
}

