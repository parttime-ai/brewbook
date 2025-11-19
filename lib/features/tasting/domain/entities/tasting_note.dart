/// Tasting Note Entity
/// 
/// Represents a user's tasting notes for a specific coffee in a session
/// Core domain entity

import '../entities/rating.dart';
import '../entities/attribute_type.dart';

class TastingNote {
  final String id;
  final String sessionId;
  final String coffeeId;
  final String userId;
  final Map<AttributeType, Rating> ratings;
  final String? impressionText;
  final DateTime createdAt;

  const TastingNote({
    required this.id,
    required this.sessionId,
    required this.coffeeId,
    required this.userId,
    required this.ratings,
    this.impressionText,
    required this.createdAt,
  });

  double calculateAverageScore() {
    if (ratings.isEmpty) return 0.0;
    final sum = ratings.values.fold<int>(
      0,
      (acc, rating) => acc + rating.value,
    );
    return sum / ratings.length;
  }

  bool isComplete() {
    // All 8 attributes must be rated
    const requiredAttributes = [
      AttributeType.fragrance,
      AttributeType.aroma,
      AttributeType.flavor,
      AttributeType.aftertaste,
      AttributeType.mouthfeel,
      AttributeType.impression,
      AttributeType.acidity,
      AttributeType.sweetness,
    ];

    for (final attribute in requiredAttributes) {
      if (!ratings.containsKey(attribute)) {
        return false;
      }
    }
    return true;
  }

  TastingNote copyWith({
    String? id,
    String? sessionId,
    String? coffeeId,
    String? userId,
    Map<AttributeType, Rating>? ratings,
    String? impressionText,
    DateTime? createdAt,
  }) {
    return TastingNote(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      coffeeId: coffeeId ?? this.coffeeId,
      userId: userId ?? this.userId,
      ratings: ratings ?? this.ratings,
      impressionText: impressionText ?? this.impressionText,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TastingNote &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'TastingNote(session: $sessionId, coffee: $coffeeId)';
}

