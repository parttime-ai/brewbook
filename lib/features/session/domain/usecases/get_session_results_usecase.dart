/// Get Session Results Use Case
/// 
/// Application layer use case for retrieving session results
/// Orchestrates domain services and repositories

import '../entities/tasting_session.dart';
import '../entities/coffee.dart';
import '../entities/session_status.dart';
import '../repositories/session_repository.dart';
import '../../../tasting/domain/entities/tasting_note.dart';
import '../../../tasting/domain/entities/attribute_type.dart';
import '../../../tasting/domain/repositories/tasting_note_repository.dart';
import '../../../tasting/domain/services/session_score_calculator.dart';

class SessionResultsResponse {
  final bool success;
  final TastingSession? session;
  final List<TastingNote>? notes;
  final Map<AttributeType, double>? aggregatedScores;
  final Coffee? topCoffee;
  final String? errorMessage;

  const SessionResultsResponse({
    required this.success,
    this.session,
    this.notes,
    this.aggregatedScores,
    this.topCoffee,
    this.errorMessage,
  });

  factory SessionResultsResponse.success({
    required TastingSession session,
    required List<TastingNote> notes,
    required Map<AttributeType, double> aggregatedScores,
    required Coffee? topCoffee,
  }) {
    return SessionResultsResponse(
      success: true,
      session: session,
      notes: notes,
      aggregatedScores: aggregatedScores,
      topCoffee: topCoffee,
    );
  }

  factory SessionResultsResponse.failure(String errorMessage) {
    return SessionResultsResponse(
      success: false,
      errorMessage: errorMessage,
    );
  }
}

class GetSessionResultsUseCase {
  final ISessionRepository sessionRepo;
  final ITastingNoteRepository noteRepo;
  final SessionScoreCalculator calculator;

  GetSessionResultsUseCase({
    required this.sessionRepo,
    required this.noteRepo,
    required this.calculator,
  });

  Future<SessionResultsResponse> execute(
    String sessionId,
    String userId,
  ) async {
    try {
      // Find session
      final session = await sessionRepo.findById(sessionId);
      if (session == null) {
        return SessionResultsResponse.failure('Session not found');
      }

      // Verify user has access (host or participant)
      if (session.hostId != userId) {
        // TODO: Check if user is a participant
        // For now, allow if session is completed
        if (session.status != SessionStatus.completed) {
          return SessionResultsResponse.failure(
            'Only the session host can view results before completion',
          );
        }
      }

      // Get all notes for the session
      final notes = await noteRepo.findBySession(sessionId);

      // Calculate aggregated scores
      final aggregatedScores = calculator.calculateAggregatedScores(notes);

      // Identify top coffee
      final topCoffee = calculator.identifyTopCoffee(session, notes);

      return SessionResultsResponse.success(
        session: session,
        notes: notes,
        aggregatedScores: aggregatedScores,
        topCoffee: topCoffee,
      );
    } catch (e) {
      return SessionResultsResponse.failure('Failed to get session results: $e');
    }
  }
}

