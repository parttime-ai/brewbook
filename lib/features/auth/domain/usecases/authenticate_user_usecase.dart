/// Authenticate User Use Case
/// 
/// Application layer use case for user authentication
/// Orchestrates authentication service and user repository

import '../services/authentication_service.dart';
import '../repositories/user_repository.dart';
import '../entities/user.dart';

class AuthCredentials {
  final String email;
  final String password;
  final String? displayName; // For sign up

  const AuthCredentials({
    required this.email,
    required this.password,
    this.displayName,
  });
}

class AuthResponse {
  final bool success;
  final User? user;
  final String? errorMessage;

  const AuthResponse({
    required this.success,
    this.user,
    this.errorMessage,
  });

  factory AuthResponse.success(User user) {
    return AuthResponse(success: true, user: user);
  }

  factory AuthResponse.failure(String errorMessage) {
    return AuthResponse(success: false, errorMessage: errorMessage);
  }
}

class AuthenticateUserUseCase {
  final IAuthenticationService authService;
  final IUserRepository userRepo;

  AuthenticateUserUseCase({
    required this.authService,
    required this.userRepo,
  });

  /// Sign in with email and password
  Future<AuthResponse> signIn(AuthCredentials credentials) async {
    try {
      final result = await authService.signIn(
        credentials.email,
        credentials.password,
      );

      if (!result.success || result.userId == null) {
        return AuthResponse.failure(
          result.errorMessage ?? 'Authentication failed',
        );
      }

      final user = await userRepo.findById(result.userId!);
      if (user == null) {
        return AuthResponse.failure('User not found after authentication');
      }

      return AuthResponse.success(user);
    } catch (e) {
      return AuthResponse.failure('Failed to sign in: $e');
    }
  }

  /// Sign up with email and password
  Future<AuthResponse> signUp(AuthCredentials credentials) async {
    try {
      if (credentials.displayName == null || credentials.displayName!.isEmpty) {
        return AuthResponse.failure('Display name is required');
      }

      final result = await authService.signUp(
        credentials.email,
        credentials.password,
        credentials.displayName!,
      );

      if (!result.success || result.userId == null) {
        return AuthResponse.failure(
          result.errorMessage ?? 'Registration failed',
        );
      }

      // Check if user profile already exists (might be created by database trigger)
      var user = await userRepo.findById(result.userId!);
      
      if (user == null) {
        // Create user entity if it doesn't exist
        user = User(
          id: result.userId!,
          email: credentials.email,
          displayName: credentials.displayName!,
        );

        try {
          user = await userRepo.create(user);
        } catch (e) {
          // If creation fails, try fetching again (might have been created by trigger)
          user = await userRepo.findById(result.userId!);
          if (user == null) {
            // If still null, rethrow the original error
            return AuthResponse.failure('Failed to create user profile: $e');
          }
        }
      }

      return AuthResponse.success(user);
    } catch (e) {
      return AuthResponse.failure('Failed to sign up: $e');
    }
  }

  /// Sign in with Google
  Future<AuthResponse> signInWithGoogle() async {
    try {
      final result = await authService.signInWithGoogle();

      if (!result.success || result.userId == null) {
        return AuthResponse.failure(
          result.errorMessage ?? 'Google authentication failed',
        );
      }

      // Check if user exists, if not create one
      var user = await userRepo.findById(result.userId!);
      if (user == null) {
        // TODO: Get user info from Google (email, display name)
        // For now, create with minimal info
        user = User(
          id: result.userId!,
          email: '', // Should be fetched from Google
          displayName: 'User', // Should be fetched from Google
        );
        user = await userRepo.create(user);
      }

      return AuthResponse.success(user);
    } catch (e) {
      return AuthResponse.failure('Failed to sign in with Google: $e');
    }
  }

  /// Sign out
  Future<void> signOut() async {
    await authService.signOut();
  }
}

