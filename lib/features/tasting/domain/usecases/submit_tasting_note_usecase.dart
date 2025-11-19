/// Submit Tasting Note Use Case
/// 
/// Application layer use case for submitting tasting notes
/// Orchestrates domain services and repositories

import '../entities/tasting_note.dart';
import '../entities/rating.dart';
import '../entities/attribute_type.dart';
import '../repositories/tasting_note_repository.dart';
import '../../../session/domain/services/session_validator.dart';

class SubmitTastingNoteRequest {
  final String sessionId;
  final String coffeeId;
  final String userId;
  final Map<AttributeType, Rating> ratings;
  final String? impressionText;

  const SubmitTastingNoteRequest({
    required this.sessionId,
    required this.coffeeId,
    required this.userId,
    required this.ratings,
    this.impressionText,
  });
}

class SubmitNoteResponse {
  final bool success;
  final TastingNote? note;
  final String? errorMessage;

  const SubmitNoteResponse({
    required this.success,
    this.note,
    this.errorMessage,
  });

  factory SubmitNoteResponse.success(TastingNote note) {
    return SubmitNoteResponse(success: true, note: note);
  }

  factory SubmitNoteResponse.failure(String errorMessage) {
    return SubmitNoteResponse(success: false, errorMessage: errorMessage);
  }
}

class SubmitTastingNoteUseCase {
  final ITastingNoteRepository noteRepo;
  final SessionValidator validator;

  SubmitTastingNoteUseCase({
    required this.noteRepo,
    required this.validator,
  });

  Future<SubmitNoteResponse> execute(SubmitTastingNoteRequest request) async {
    try {
      // Create tasting note entity
      final note = TastingNote(
        id: _generateId(),
        sessionId: request.sessionId,
        coffeeId: request.coffeeId,
        userId: request.userId,
        ratings: request.ratings,
        impressionText: request.impressionText,
        createdAt: DateTime.now(),
      );

      // Validate note
      final validation = validator.validateTastingNote(note);
      if (!validation.isValid) {
        return SubmitNoteResponse.failure(
          'Invalid tasting note: ${validation.errors.join(", ")}',
        );
      }

      // Save to repository
      final savedNote = await noteRepo.create(note);

      return SubmitNoteResponse.success(savedNote);
    } catch (e) {
      return SubmitNoteResponse.failure('Failed to submit tasting note: $e');
    }
  }

  String _generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
}

