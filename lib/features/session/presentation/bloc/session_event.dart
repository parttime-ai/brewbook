/// Session Events
/// 
/// Events for session management BLoC

import 'package:equatable/equatable.dart';
import '../../domain/entities/coffee.dart';
import '../../domain/entities/session_type.dart';
import '../../domain/value_objects/brew_settings.dart';

abstract class SessionEvent extends Equatable {
  const SessionEvent();

  @override
  List<Object?> get props => [];
}

class CreateSessionRequested extends SessionEvent {
  final String name;
  final SessionType type;
  final String hostId;
  final List<Coffee> coffees;
  final BrewSettings? brewSettings;
  final bool allowLateJoin;

  const CreateSessionRequested({
    required this.name,
    required this.type,
    required this.hostId,
    required this.coffees,
    this.brewSettings,
    this.allowLateJoin = false,
  });

  @override
  List<Object?> get props => [
        name,
        type,
        hostId,
        coffees,
        brewSettings,
        allowLateJoin,
      ];
}

class JoinSessionRequested extends SessionEvent {
  final String code;
  final String userId;

  const JoinSessionRequested({
    required this.code,
    required this.userId,
  });

  @override
  List<Object?> get props => [code, userId];
}

class StartSessionRequested extends SessionEvent {
  final String sessionId;
  final String userId;

  const StartSessionRequested({
    required this.sessionId,
    required this.userId,
  });

  @override
  List<Object?> get props => [sessionId, userId];
}

class CompleteSessionRequested extends SessionEvent {
  final String sessionId;
  final String userId;

  const CompleteSessionRequested({
    required this.sessionId,
    required this.userId,
  });

  @override
  List<Object?> get props => [sessionId, userId];
}

class LoadSessionRequested extends SessionEvent {
  final String sessionId;

  const LoadSessionRequested({required this.sessionId});

  @override
  List<Object?> get props => [sessionId];
}

