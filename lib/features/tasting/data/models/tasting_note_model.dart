/// Tasting Note Data Model
/// 
/// Data model for Supabase database mapping
/// Converts between domain entities and database records

import '../../domain/entities/tasting_note.dart';
import '../../domain/entities/rating.dart';
import '../../domain/entities/attribute_type.dart';

class TastingNoteModel {
  final String id;
  final String sessionId;
  final String coffeeId;
  final String userId;
  final Map<String, int> ratings; // attribute_type -> value
  final String? impressionText;
  final DateTime createdAt;

  TastingNoteModel({
    required this.id,
    required this.sessionId,
    required this.coffeeId,
    required this.userId,
    required this.ratings,
    this.impressionText,
    required this.createdAt,
  });

  factory TastingNoteModel.fromJson(Map<String, dynamic> json) {
    return TastingNoteModel(
      id: json['id'] as String,
      sessionId: json['session_id'] as String,
      coffeeId: json['coffee_id'] as String,
      userId: json['user_id'] as String,
      ratings: Map<String, int>.from(
        json['ratings'] as Map<String, dynamic>,
      ),
      impressionText: json['impression_text'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'session_id': sessionId,
      'coffee_id': coffeeId,
      'user_id': userId,
      'ratings': ratings,
      'impression_text': impressionText,
      'created_at': createdAt.toIso8601String(),
    };
  }

  TastingNote toDomain() {
    final domainRatings = <AttributeType, Rating>{};
    for (final entry in ratings.entries) {
      final attribute = _attributeFromString(entry.key);
      domainRatings[attribute] = Rating(
        attribute: attribute,
        value: entry.value,
      );
    }

    return TastingNote(
      id: id,
      sessionId: sessionId,
      coffeeId: coffeeId,
      userId: userId,
      ratings: domainRatings,
      impressionText: impressionText,
      createdAt: createdAt,
    );
  }

  factory TastingNoteModel.fromDomain(TastingNote note) {
    final ratingsMap = <String, int>{};
    for (final entry in note.ratings.entries) {
      ratingsMap[_attributeToString(entry.key)] = entry.value.value;
    }

    return TastingNoteModel(
      id: note.id,
      sessionId: note.sessionId,
      coffeeId: note.coffeeId,
      userId: note.userId,
      ratings: ratingsMap,
      impressionText: note.impressionText,
      createdAt: note.createdAt,
    );
  }

  static AttributeType _attributeFromString(String str) {
    return AttributeType.values.firstWhere(
      (e) => e.name == str.toLowerCase(),
      orElse: () => AttributeType.fragrance,
    );
  }

  static String _attributeToString(AttributeType attribute) {
    return attribute.name;
  }
}

