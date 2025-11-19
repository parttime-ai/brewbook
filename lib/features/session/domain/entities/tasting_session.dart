/// Tasting Session Entity
/// 
/// Represents a coffee tasting session (solo or group)
/// Core domain entity

import '../value_objects/brew_settings.dart';
import '../value_objects/session_code.dart';
import 'session_type.dart';
import 'session_status.dart';
import 'coffee.dart';

class TastingSession {
  final String id;
  final String name;
  final SessionType type;
  final String hostId;
  final List<Coffee> coffees;
  final SessionStatus status;
  final DateTime createdAt;
  final BrewSettings? brewSettings;
  final SessionCode? sessionCode;
  final bool allowLateJoin;

  TastingSession({
    required this.id,
    required this.name,
    required this.type,
    required this.hostId,
    required this.coffees,
    this.status = SessionStatus.created,
    required this.createdAt,
    this.brewSettings,
    this.sessionCode,
    this.allowLateJoin = false,
  }) : assert(name.isNotEmpty, 'Session name cannot be empty'),
       assert(coffees.isNotEmpty, 'Session must have at least one coffee'),
       assert(
         type == SessionType.group ? sessionCode != null : true,
         'Group sessions must have a session code',
       );

  bool canJoin() {
    if (status == SessionStatus.completed) return false;
    if (status == SessionStatus.inProgress && !allowLateJoin) return false;
    return true;
  }

  bool isComplete() {
    return status == SessionStatus.completed;
  }

  TastingSession start() {
    if (status != SessionStatus.created) {
      throw StateError('Session can only be started from created status');
    }
    return copyWith(status: SessionStatus.inProgress);
  }

  TastingSession finish() {
    if (status != SessionStatus.inProgress) {
      throw StateError('Session can only be finished from in-progress status');
    }
    return copyWith(status: SessionStatus.completed);
  }

  TastingSession copyWith({
    String? id,
    String? name,
    SessionType? type,
    String? hostId,
    List<Coffee>? coffees,
    SessionStatus? status,
    DateTime? createdAt,
    BrewSettings? brewSettings,
    SessionCode? sessionCode,
    bool? allowLateJoin,
  }) {
    return TastingSession(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      hostId: hostId ?? this.hostId,
      coffees: coffees ?? this.coffees,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      brewSettings: brewSettings ?? this.brewSettings,
      sessionCode: sessionCode ?? this.sessionCode,
      allowLateJoin: allowLateJoin ?? this.allowLateJoin,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TastingSession &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'TastingSession($name, ${type.name})';
}

