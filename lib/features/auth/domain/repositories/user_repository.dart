/// User Repository Interface
/// 
/// Defines the contract for user data persistence
/// Part of the domain layer - no implementation details

import '../entities/user.dart';

abstract class IUserRepository {
  /// Create a new user
  Future<User> create(User user);

  /// Find a user by ID
  Future<User?> findById(String id);

  /// Find a user by email
  Future<User?> findByEmail(String email);

  /// Update an existing user
  Future<User> update(User user);

  /// Delete a user
  Future<bool> delete(String id);
}

