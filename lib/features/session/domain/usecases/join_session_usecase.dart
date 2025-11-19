/// Join Session Use Case
/// 
/// Application layer use case for joining a group session
/// Orchestrates domain services and repositories

import '../entities/tasting_session.dart';
import '../entities/session_type.dart';
import '../repositories/session_repository.dart';
import '../../../auth/domain/repositories/user_repository.dart';

class JoinSessionResponse {
  final bool success;
  final TastingSession? session;
  final String? errorMessage;

  const JoinSessionResponse({
    required this.success,
    this.session,
    this.errorMessage,
  });

  factory JoinSessionResponse.success(TastingSession session) {
    return JoinSessionResponse(success: true, session: session);
  }

  factory JoinSessionResponse.failure(String errorMessage) {
    return JoinSessionResponse(success: false, errorMessage: errorMessage);
  }
}

class JoinSessionUseCase {
  final ISessionRepository sessionRepo;
  final IUserRepository userRepo;

  JoinSessionUseCase({
    required this.sessionRepo,
    required this.userRepo,
  });

  Future<JoinSessionResponse> execute(String code, String userId) async {
    try {
      // Verify user exists
      final user = await userRepo.findById(userId);
      if (user == null) {
        return JoinSessionResponse.failure('User not found');
      }

      // Find session by code
      final session = await sessionRepo.findByCode(code);
      if (session == null) {
        return JoinSessionResponse.failure('Session not found');
      }

      // Check if session can be joined
      if (!session.canJoin()) {
        return JoinSessionResponse.failure(
          'Session cannot be joined. It may be completed or not allow late join.',
        );
      }

      // Check if session is group type
      if (session.type != SessionType.group) {
        return JoinSessionResponse.failure('Session is not a group session');
      }

      return JoinSessionResponse.success(session);
    } catch (e) {
      return JoinSessionResponse.failure('Failed to join session: $e');
    }
  }
}

