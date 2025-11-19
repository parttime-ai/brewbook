/// Supabase Authentication Service Implementation
/// 
/// Infrastructure layer implementation of IAuthenticationService

import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/services/authentication_service.dart';

class SupabaseAuthenticationService implements IAuthenticationService {
  final SupabaseClient _client;

  SupabaseAuthenticationService(this._client);

  @override
  Future<AuthResult> signIn(String email, String password) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user != null) {
        return AuthResult.success(response.user!.id);
      }
      return AuthResult.failure('Sign in failed');
    } catch (e) {
      return AuthResult.failure(e.toString());
    }
  }

  @override
  Future<AuthResult> signUp(
    String email,
    String password,
    String displayName,
  ) async {
    try {
      final response = await _client.auth.signUp(
        email: email,
        password: password,
        data: {
          'display_name': displayName,
        },
      );

      if (response.user != null) {
        return AuthResult.success(response.user!.id);
      }
      return AuthResult.failure('Sign up failed');
    } catch (e) {
      return AuthResult.failure(e.toString());
    }
  }

  @override
  Future<AuthResult> signInWithGoogle() async {
    try {
      await _client.auth.signInWithOAuth(
        OAuthProvider.google,
      );

      // OAuth flow is async, need to handle redirect
      // For now, return failure - this needs proper OAuth handling
      return AuthResult.failure('Google sign in not fully implemented');
    } catch (e) {
      return AuthResult.failure(e.toString());
    }
  }

  @override
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  @override
  Future<void> resetPassword(String email) async {
    try {
      await _client.auth.resetPasswordForEmail(email);
    } catch (e) {
      throw Exception('Failed to reset password: $e');
    }
  }

  @override
  String? getCurrentUserId() {
    return _client.auth.currentUser?.id;
  }

  @override
  bool isAuthenticated() {
    return _client.auth.currentUser != null;
  }
}

