/// Authentication BLoC
/// 
/// Manages authentication state and handles authentication events
/// Connects presentation layer with authentication use case

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/authenticate_user_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthenticateUserUseCase _authenticateUserUseCase;

  AuthBloc({
    required AuthenticateUserUseCase authenticateUserUseCase,
  })  : _authenticateUserUseCase = authenticateUserUseCase,
        super(const AuthInitial()) {
    on<AuthCheckStatus>(_onCheckStatus);
    on<AuthSignInRequested>(_onSignInRequested);
    on<AuthSignUpRequested>(_onSignUpRequested);
    on<AuthSignInWithGoogleRequested>(_onSignInWithGoogleRequested);
    on<AuthSignOutRequested>(_onSignOutRequested);
    on<AuthPasswordResetRequested>(_onPasswordResetRequested);

    // Check initial auth status
    add(const AuthCheckStatus());
  }

  Future<void> _onCheckStatus(
    AuthCheckStatus event,
    Emitter<AuthState> emit,
  ) async {
    // TODO: Check if user is already authenticated
    // For now, emit unauthenticated
    emit(const AuthUnauthenticated());
  }

  Future<void> _onSignInRequested(
    AuthSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    try {
      final response = await _authenticateUserUseCase.signIn(
        AuthCredentials(
          email: event.email,
          password: event.password,
        ),
      );

      if (response.success && response.user != null) {
        emit(AuthAuthenticated(user: response.user!));
      } else {
        emit(AuthError(message: response.errorMessage ?? 'Sign in failed'));
      }
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> _onSignUpRequested(
    AuthSignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    try {
      final response = await _authenticateUserUseCase.signUp(
        AuthCredentials(
          email: event.email,
          password: event.password,
          displayName: event.displayName,
        ),
      );

      if (response.success && response.user != null) {
        emit(AuthAuthenticated(user: response.user!));
      } else {
        emit(AuthError(message: response.errorMessage ?? 'Sign up failed'));
      }
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> _onSignInWithGoogleRequested(
    AuthSignInWithGoogleRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    try {
      final response = await _authenticateUserUseCase.signInWithGoogle();

      if (response.success && response.user != null) {
        emit(AuthAuthenticated(user: response.user!));
      } else {
        emit(AuthError(message: response.errorMessage ?? 'Google sign in failed'));
      }
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> _onSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      await _authenticateUserUseCase.signOut();
      emit(const AuthUnauthenticated());
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> _onPasswordResetRequested(
    AuthPasswordResetRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      // TODO: Implement password reset in use case
      // For now, just emit success
      emit(AuthPasswordResetSent(email: event.email));
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }
}

