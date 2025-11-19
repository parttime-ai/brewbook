/// Session Data Model
/// 
/// Data model for Supabase database mapping
/// Converts between domain entities and database records

import '../../domain/entities/tasting_session.dart';
import '../../domain/entities/session_type.dart';
import '../../domain/entities/session_status.dart';
import '../../domain/entities/coffee.dart';
import '../../domain/value_objects/brew_settings.dart';
import '../../domain/value_objects/session_code.dart';

// Import for Temperature and BrewRatio
import '../../domain/value_objects/brew_settings.dart' show Temperature, BrewRatio;

class SessionModel {
  final String id;
  final String name;
  final String type; // 'solo' or 'group'
  final String hostId;
  final List<String> coffeeIds;
  final String status; // 'created', 'in_progress', 'completed'
  final DateTime createdAt;
  final Map<String, dynamic>? brewSettings;
  final String? sessionCode;
  final DateTime? sessionCodeExpiresAt;
  final bool allowLateJoin;

  SessionModel({
    required this.id,
    required this.name,
    required this.type,
    required this.hostId,
    required this.coffeeIds,
    required this.status,
    required this.createdAt,
    this.brewSettings,
    this.sessionCode,
    this.sessionCodeExpiresAt,
    this.allowLateJoin = false,
  });

  // Convert from JSON (Supabase)
  factory SessionModel.fromJson(Map<String, dynamic> json) {
    return SessionModel(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      hostId: json['host_id'] as String,
      coffeeIds: List<String>.from(json['coffee_ids'] as List),
      status: json['status'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      brewSettings: json['brew_settings'] as Map<String, dynamic>?,
      sessionCode: json['session_code'] as String?,
      sessionCodeExpiresAt: json['session_code_expires_at'] != null
          ? DateTime.parse(json['session_code_expires_at'] as String)
          : null,
      allowLateJoin: json['allow_late_join'] as bool? ?? false,
    );
  }

  // Convert to JSON (Supabase)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'host_id': hostId,
      'coffee_ids': coffeeIds,
      'status': status,
      'created_at': createdAt.toIso8601String(),
      'brew_settings': brewSettings,
      'session_code': sessionCode,
      'session_code_expires_at': sessionCodeExpiresAt?.toIso8601String(),
      'allow_late_join': allowLateJoin,
    };
  }

  // Convert to domain entity
  TastingSession toDomain(List<Coffee> coffees) {
    return TastingSession(
      id: id,
      name: name,
      type: type == 'group' ? SessionType.group : SessionType.solo,
      hostId: hostId,
      coffees: coffees,
      status: _statusFromString(status),
      createdAt: createdAt,
      brewSettings: brewSettings != null
          ? _brewSettingsFromJson(brewSettings!)
          : null,
      sessionCode: sessionCode != null
          ? SessionCode(
              code: sessionCode!,
              expiresAt: sessionCodeExpiresAt,
            )
          : null,
      allowLateJoin: allowLateJoin,
    );
  }

  // Convert from domain entity
  factory SessionModel.fromDomain(TastingSession session) {
    return SessionModel(
      id: session.id,
      name: session.name,
      type: session.type == SessionType.group ? 'group' : 'solo',
      hostId: session.hostId,
      coffeeIds: session.coffees.map((c) => c.id).toList(),
      status: _statusToString(session.status),
      createdAt: session.createdAt,
      brewSettings: session.brewSettings != null
          ? _brewSettingsToJson(session.brewSettings!)
          : null,
      sessionCode: session.sessionCode?.code,
      sessionCodeExpiresAt: session.sessionCode?.expiresAt,
      allowLateJoin: session.allowLateJoin,
    );
  }

  static SessionStatus _statusFromString(String status) {
    switch (status) {
      case 'created':
        return SessionStatus.created;
      case 'in_progress':
        return SessionStatus.inProgress;
      case 'completed':
        return SessionStatus.completed;
      default:
        return SessionStatus.created;
    }
  }

  static String _statusToString(SessionStatus status) {
    switch (status) {
      case SessionStatus.created:
        return 'created';
      case SessionStatus.inProgress:
        return 'in_progress';
      case SessionStatus.completed:
        return 'completed';
    }
  }

  static BrewSettings _brewSettingsFromJson(Map<String, dynamic> json) {
    return BrewSettings(
      waterTemp: json['water_temp'] != null
          ? Temperature(celsius: json['water_temp'] as double)
          : null,
      grindSize: json['grind_size'] as String?,
      ratio: json['ratio'] != null
          ? BrewRatio(
              coffeeGrams: json['ratio']['coffee_grams'] as double,
              waterMl: json['ratio']['water_ml'] as double,
            )
          : null,
      blindTastingMode: json['blind_tasting_mode'] as bool? ?? false,
    );
  }

  static Map<String, dynamic> _brewSettingsToJson(BrewSettings settings) {
    return {
      if (settings.waterTemp != null)
        'water_temp': settings.waterTemp!.celsius,
      if (settings.grindSize != null) 'grind_size': settings.grindSize,
      if (settings.ratio != null)
        'ratio': {
          'coffee_grams': settings.ratio!.coffeeGrams,
          'water_ml': settings.ratio!.waterMl,
        },
      'blind_tasting_mode': settings.blindTastingMode,
    };
  }
}

