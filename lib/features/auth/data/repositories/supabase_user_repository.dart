/// Supabase User Repository Implementation
/// 
/// Infrastructure layer implementation of IUserRepository
/// Uses auth.users metadata instead of a separate public.users table

import 'package:supabase_flutter/supabase_flutter.dart' hide User;
import 'package:supabase_flutter/supabase_flutter.dart' as supabase show User;
import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';

class SupabaseUserRepository implements IUserRepository {
  final SupabaseClient _client;

  SupabaseUserRepository(this._client);

  @override
  Future<User> create(User user) async {
    try {
      // User metadata is already set during signup via authentication service
      // Get current authenticated user
      var authUser = _client.auth.currentUser;
      
      // If currentUser is null, try to get the user by refreshing the session
      // This handles cases where email confirmation is required
      if (authUser == null) {
        try {
          final session = _client.auth.currentSession;
          if (session != null) {
            authUser = session.user;
          }
        } catch (_) {
          // Session refresh failed, continue with null check
        }
      }
      
      // If still null or ID doesn't match, we can't update metadata
      // but we can still return the user object as-is (metadata was set during signup)
      if (authUser == null || authUser.id != user.id) {
        // Return the user object as provided - metadata should already be set during signup
        // This handles the case where email confirmation is required
        return user;
      }

      // Update metadata if needed (in case it wasn't set during signup)
      if (authUser.userMetadata?['display_name'] != user.displayName ||
          authUser.userMetadata?['preferences'] == null) {
        final response = await _client.auth.updateUser(
          UserAttributes(
            data: {
              'display_name': user.displayName,
              if (user.preferences != null)
                'preferences': {
                  if (user.preferences!.preferredLanguage != null)
                    'preferred_language': user.preferences!.preferredLanguage,
                  if (user.preferences!.emailNotifications != null)
                    'email_notifications': user.preferences!.emailNotifications,
                  if (user.preferences!.defaultCurrency != null)
                    'default_currency': user.preferences!.defaultCurrency,
                },
            },
          ),
        );
        
        // Return user from updated response
        if (response.user != null) {
          return _userFromAuthUser(response.user!);
        }
      }

      return _userFromAuthUser(authUser);
    } catch (e) {
      throw Exception('Failed to create user: $e');
    }
  }

  @override
  Future<User?> findById(String id) async {
    try {
      // Get current user if it matches the requested ID
      final authUser = _client.auth.currentUser;
      if (authUser != null && authUser.id == id) {
        return _userFromAuthUser(authUser);
      }

      // If not current user, try to fetch from admin API
      // Note: This requires admin privileges or the user to be authenticated
      // For now, we'll only return the current user
      return null;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<User?> findByEmail(String email) async {
    try {
      // Get current user if email matches
      final authUser = _client.auth.currentUser;
      if (authUser != null && authUser.email == email) {
        return _userFromAuthUser(authUser);
      }

      // Note: We can't query auth.users by email from client
      // This would require admin API access
      return null;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<User> update(User user) async {
    try {
      final authUser = _client.auth.currentUser;
      if (authUser == null || authUser.id != user.id) {
        throw Exception('User not authenticated or ID mismatch');
      }

      // Update user metadata
      final response = await _client.auth.updateUser(
        UserAttributes(
          email: user.email != authUser.email ? user.email : null,
          data: {
            'display_name': user.displayName,
            if (user.preferences != null)
              'preferences': {
                if (user.preferences!.preferredLanguage != null)
                  'preferred_language': user.preferences!.preferredLanguage,
                if (user.preferences!.emailNotifications != null)
                  'email_notifications': user.preferences!.emailNotifications,
                if (user.preferences!.defaultCurrency != null)
                  'default_currency': user.preferences!.defaultCurrency,
              },
          },
        ),
      );

      // Return updated user from response
      if (response.user != null) {
        return _userFromAuthUser(response.user!);
      }

      return user;
    } catch (e) {
      throw Exception('Failed to update user: $e');
    }
  }

  @override
  Future<bool> delete(String id) async {
    try {
      // Note: Deleting auth users typically requires admin API
      // For now, we'll just sign out the current user
      final authUser = _client.auth.currentUser;
      if (authUser != null && authUser.id == id) {
        await _client.auth.signOut();
        return true;
      }
      return false;
    } catch (e) {
      throw Exception('Failed to delete user: $e');
    }
  }

  /// Convert Supabase Auth User to domain User entity
  User _userFromAuthUser(supabase.User authUser) {
    final metadata = authUser.userMetadata ?? {};
    final displayName = metadata['display_name'] as String? ??
        'User';
    final email = authUser.email ?? '';
    
    final prefsJson = metadata['preferences'] as Map<String, dynamic>?;
    final preferences = prefsJson != null
        ? UserPreferences(
            preferredLanguage: prefsJson['preferred_language'] as String?,
            emailNotifications: prefsJson['email_notifications'] as bool?,
            defaultCurrency: prefsJson['default_currency'] as String?,
          )
        : null;

    return User(
      id: authUser.id,
      email: email,
      displayName: displayName,
      preferences: preferences,
    );
  }
}

