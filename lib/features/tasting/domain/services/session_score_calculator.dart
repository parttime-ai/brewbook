/// Session Score Calculator Domain Service
/// 
/// Calculates scores and aggregates results for tasting sessions
/// Part of the domain layer

import '../entities/tasting_note.dart';
import '../entities/attribute_type.dart';
import '../../../session/domain/entities/coffee.dart';
import '../../../session/domain/entities/tasting_session.dart';

class SessionScoreCalculator {
  /// Calculate average score for a single tasting note
  double calculateAverageScore(TastingNote note) {
    return note.calculateAverageScore();
  }

  /// Calculate aggregated scores across all notes for a session
  Map<AttributeType, double> calculateAggregatedScores(
    List<TastingNote> notes,
  ) {
    if (notes.isEmpty) return {};

    final aggregated = <AttributeType, List<int>>{};

    for (final note in notes) {
      for (final entry in note.ratings.entries) {
        aggregated.putIfAbsent(entry.key, () => []).add(entry.value.value);
      }
    }

    return aggregated.map(
      (attribute, values) => MapEntry(
        attribute,
        values.reduce((a, b) => a + b) / values.length,
      ),
    );
  }

  /// Identify the top-rated coffee in a session
  Coffee? identifyTopCoffee(
    TastingSession session,
    List<TastingNote> notes,
  ) {
    if (notes.isEmpty || session.coffees.isEmpty) return null;

    // Group notes by coffee ID
    final coffeeScores = <String, List<double>>{};

    for (final note in notes) {
      final avgScore = calculateAverageScore(note);
      coffeeScores.putIfAbsent(note.coffeeId, () => []).add(avgScore);
    }

    // Calculate average score per coffee
    final coffeeAverages = coffeeScores.map(
      (coffeeId, scores) => MapEntry(
        coffeeId,
        scores.reduce((a, b) => a + b) / scores.length,
      ),
    );

    // Find coffee with highest average
    if (coffeeAverages.isEmpty) return null;

    final topEntry = coffeeAverages.entries.reduce(
      (a, b) => a.value > b.value ? a : b,
    );

    return session.coffees.firstWhere(
      (coffee) => coffee.id == topEntry.key,
      orElse: () => session.coffees.first,
    );
  }
}

