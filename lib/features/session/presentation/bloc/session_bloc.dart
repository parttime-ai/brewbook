/// Session Management BLoC
/// 
/// Manages session state and handles session events
/// Connects presentation layer with session use cases

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/create_session_usecase.dart';
import '../../domain/usecases/join_session_usecase.dart';
import '../../domain/usecases/start_session_usecase.dart';
import '../../domain/usecases/complete_session_usecase.dart';
import '../../domain/repositories/session_repository.dart';
import 'session_event.dart';
import 'session_state.dart';

class SessionBloc extends Bloc<SessionEvent, SessionState> {
  final CreateSessionUseCase _createSessionUseCase;
  final JoinSessionUseCase _joinSessionUseCase;
  final StartSessionUseCase _startSessionUseCase;
  final CompleteSessionUseCase _completeSessionUseCase;
  final ISessionRepository _sessionRepository;

  SessionBloc({
    required CreateSessionUseCase createSessionUseCase,
    required JoinSessionUseCase joinSessionUseCase,
    required StartSessionUseCase startSessionUseCase,
    required CompleteSessionUseCase completeSessionUseCase,
    required ISessionRepository sessionRepository,
  })  : _createSessionUseCase = createSessionUseCase,
        _joinSessionUseCase = joinSessionUseCase,
        _startSessionUseCase = startSessionUseCase,
        _completeSessionUseCase = completeSessionUseCase,
        _sessionRepository = sessionRepository,
        super(const SessionInitial()) {
    on<CreateSessionRequested>(_onCreateSessionRequested);
    on<JoinSessionRequested>(_onJoinSessionRequested);
    on<StartSessionRequested>(_onStartSessionRequested);
    on<CompleteSessionRequested>(_onCompleteSessionRequested);
    on<LoadSessionRequested>(_onLoadSessionRequested);
  }

  Future<void> _onCreateSessionRequested(
    CreateSessionRequested event,
    Emitter<SessionState> emit,
  ) async {
    emit(const SessionLoading());

    try {
      final response = await _createSessionUseCase.execute(
        CreateSessionRequest(
          name: event.name,
          type: event.type,
          hostId: event.hostId,
          coffees: event.coffees,
          brewSettings: event.brewSettings,
          allowLateJoin: event.allowLateJoin,
        ),
      );

      if (response.success && response.session != null) {
        emit(SessionCreated(session: response.session!));
      } else {
        emit(SessionError(message: response.errorMessage ?? 'Failed to create session'));
      }
    } catch (e) {
      emit(SessionError(message: e.toString()));
    }
  }

  Future<void> _onJoinSessionRequested(
    JoinSessionRequested event,
    Emitter<SessionState> emit,
  ) async {
    emit(const SessionLoading());

    try {
      final response = await _joinSessionUseCase.execute(
        event.code,
        event.userId,
      );

      if (response.success && response.session != null) {
        emit(SessionJoined(session: response.session!));
      } else {
        emit(SessionError(message: response.errorMessage ?? 'Failed to join session'));
      }
    } catch (e) {
      emit(SessionError(message: e.toString()));
    }
  }

  Future<void> _onStartSessionRequested(
    StartSessionRequested event,
    Emitter<SessionState> emit,
  ) async {
    emit(const SessionLoading());

    try {
      final response = await _startSessionUseCase.execute(
        event.sessionId,
        event.userId,
      );

      if (response.success && response.session != null) {
        emit(SessionStarted(session: response.session!));
      } else {
        emit(SessionError(message: response.errorMessage ?? 'Failed to start session'));
      }
    } catch (e) {
      emit(SessionError(message: e.toString()));
    }
  }

  Future<void> _onCompleteSessionRequested(
    CompleteSessionRequested event,
    Emitter<SessionState> emit,
  ) async {
    emit(const SessionLoading());

    try {
      final response = await _completeSessionUseCase.execute(
        event.sessionId,
        event.userId,
      );

      if (response.success && response.session != null) {
        emit(SessionCompleted(session: response.session!));
      } else {
        emit(SessionError(message: response.errorMessage ?? 'Failed to complete session'));
      }
    } catch (e) {
      emit(SessionError(message: e.toString()));
    }
  }

  Future<void> _onLoadSessionRequested(
    LoadSessionRequested event,
    Emitter<SessionState> emit,
  ) async {
    emit(const SessionLoading());

    try {
      final session = await _sessionRepository.findById(event.sessionId);
      if (session != null) {
        emit(SessionLoaded(session: session));
      } else {
        emit(const SessionError(message: 'Session not found'));
      }
    } catch (e) {
      emit(SessionError(message: e.toString()));
    }
  }
}

