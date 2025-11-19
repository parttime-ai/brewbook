/// Tasting Note Repository Interface
/// 
/// Defines the contract for tasting note data persistence
/// Part of the domain layer - no implementation details

import '../entities/tasting_note.dart';

abstract class ITastingNoteRepository {
  /// Create a new tasting note
  Future<TastingNote> create(TastingNote note);

  /// Find all notes for a specific session and user
  Future<List<TastingNote>> findBySessionAndUser(
    String sessionId,
    String userId,
  );

  /// Find all notes for a specific session
  Future<List<TastingNote>> findBySession(String sessionId);

  /// Find a note by its ID
  Future<TastingNote?> findById(String id);

  /// Update an existing note
  Future<TastingNote> update(TastingNote note);

  /// Delete a note
  Future<bool> delete(String id);
}

