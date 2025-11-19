/// Supabase User Repository Implementation
/// 
/// Infrastructure layer implementation of IUserRepository

import 'package:supabase_flutter/supabase_flutter.dart' hide User;
import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';
import '../../../../core/config/supabase_config.dart';

class SupabaseUserRepository implements IUserRepository {
  final SupabaseClient _client;

  SupabaseUserRepository(this._client);

  @override
  Future<User> create(User user) async {
    try {
      await _client.from(SupabaseConfig.usersTable).insert({
        'id': user.id,
        'email': user.email,
        'display_name': user.displayName,
        'preferences': user.preferences != null
            ? {
                'preferred_language': user.preferences!.preferredLanguage,
                'email_notifications': user.preferences!.emailNotifications,
                'default_currency': user.preferences!.defaultCurrency,
              }
            : null,
        'created_at': DateTime.now().toIso8601String(),
      });
      return user;
    } catch (e) {
      throw Exception('Failed to create user: $e');
    }
  }

  @override
  Future<User?> findById(String id) async {
    try {
      final response = await _client
          .from(SupabaseConfig.usersTable)
          .select()
          .eq('id', id)
          .single();

      return _userFromJson(response);
    } catch (e) {
      if (e.toString().contains('PGRST116')) {
        return null;
      }
      throw Exception('Failed to find user by id: $e');
    }
  }

  @override
  Future<User?> findByEmail(String email) async {
    try {
      final response = await _client
          .from(SupabaseConfig.usersTable)
          .select()
          .eq('email', email)
          .single();

      return _userFromJson(response);
    } catch (e) {
      if (e.toString().contains('PGRST116')) {
        return null;
      }
      throw Exception('Failed to find user by email: $e');
    }
  }

  @override
  Future<User> update(User user) async {
    try {
      await _client.from(SupabaseConfig.usersTable).update({
        'email': user.email,
        'display_name': user.displayName,
        'preferences': user.preferences != null
            ? {
                'preferred_language': user.preferences!.preferredLanguage,
                'email_notifications': user.preferences!.emailNotifications,
                'default_currency': user.preferences!.defaultCurrency,
              }
            : null,
        'updated_at': DateTime.now().toIso8601String(),
      }).eq('id', user.id);

      return user;
    } catch (e) {
      throw Exception('Failed to update user: $e');
    }
  }

  @override
  Future<bool> delete(String id) async {
    try {
      await _client.from(SupabaseConfig.usersTable).delete().eq('id', id);
      return true;
    } catch (e) {
      throw Exception('Failed to delete user: $e');
    }
  }

  User _userFromJson(Map<String, dynamic> json) {
    final prefsJson = json['preferences'] as Map<String, dynamic>?;
    return User(
      id: json['id'] as String,
      email: json['email'] as String,
      displayName: json['display_name'] as String,
      preferences: prefsJson != null
          ? UserPreferences(
              preferredLanguage: prefsJson['preferred_language'] as String?,
              emailNotifications: prefsJson['email_notifications'] as bool?,
              defaultCurrency: prefsJson['default_currency'] as String?,
            )
          : null,
    );
  }
}

