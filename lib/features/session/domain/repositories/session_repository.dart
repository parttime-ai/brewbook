/// Session Repository Interface
/// 
/// Defines the contract for session data persistence
/// Part of the domain layer - no implementation details

import '../entities/tasting_session.dart';

abstract class ISessionRepository {
  /// Create a new tasting session
  Future<TastingSession> create(TastingSession session);

  /// Find a session by its ID
  Future<TastingSession?> findById(String id);

  /// Update an existing session
  Future<TastingSession> update(TastingSession session);

  /// Delete a session
  Future<bool> delete(String id);

  /// Find a session by its code (for joining)
  Future<TastingSession?> findByCode(String code);

  /// Find all sessions for a user (host or participant)
  Future<List<TastingSession>> findByUserId(String userId);
}

