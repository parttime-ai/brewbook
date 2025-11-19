/// Session States
/// 
/// States for session management BLoC

import 'package:equatable/equatable.dart';
import '../../domain/entities/tasting_session.dart';

abstract class SessionState extends Equatable {
  const SessionState();

  @override
  List<Object?> get props => [];
}

class SessionInitial extends SessionState {
  const SessionInitial();
}

class SessionLoading extends SessionState {
  const SessionLoading();
}

class SessionCreated extends SessionState {
  final TastingSession session;

  const SessionCreated({required this.session});

  @override
  List<Object?> get props => [session];
}

class SessionJoined extends SessionState {
  final TastingSession session;

  const SessionJoined({required this.session});

  @override
  List<Object?> get props => [session];
}

class SessionStarted extends SessionState {
  final TastingSession session;

  const SessionStarted({required this.session});

  @override
  List<Object?> get props => [session];
}

class SessionCompleted extends SessionState {
  final TastingSession session;

  const SessionCompleted({required this.session});

  @override
  List<Object?> get props => [session];
}

class SessionLoaded extends SessionState {
  final TastingSession session;

  const SessionLoaded({required this.session});

  @override
  List<Object?> get props => [session];
}

class SessionError extends SessionState {
  final String message;

  const SessionError({required this.message});

  @override
  List<Object?> get props => [message];
}

