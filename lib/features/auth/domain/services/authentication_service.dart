/// Authentication Service Interface
/// 
/// Defines the contract for user authentication
/// Part of the domain layer - no implementation details

class AuthResult {
  final bool success;
  final String? userId;
  final String? errorMessage;

  const AuthResult({
    required this.success,
    this.userId,
    this.errorMessage,
  });

  factory AuthResult.success(String userId) {
    return AuthResult(success: true, userId: userId);
  }

  factory AuthResult.failure(String errorMessage) {
    return AuthResult(success: false, errorMessage: errorMessage);
  }
}

abstract class IAuthenticationService {
  /// Sign in with email and password
  Future<AuthResult> signIn(String email, String password);

  /// Sign up with email and password
  Future<AuthResult> signUp(String email, String password, String displayName);

  /// Sign in with Google
  Future<AuthResult> signInWithGoogle();

  /// Sign out the current user
  Future<void> signOut();

  /// Request password reset
  Future<void> resetPassword(String email);

  /// Get current user ID
  String? getCurrentUserId();

  /// Check if user is authenticated
  bool isAuthenticated();
}

