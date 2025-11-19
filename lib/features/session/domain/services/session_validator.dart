/// Session Validator Domain Service
/// 
/// Validates domain entities and business rules
/// Part of the domain layer

import '../entities/coffee.dart';
import '../entities/tasting_session.dart';
import '../entities/session_status.dart';
import '../entities/session_type.dart';
import '../../../tasting/domain/entities/tasting_note.dart';

class ValidationResult {
  final bool isValid;
  final List<String> errors;

  const ValidationResult({
    required this.isValid,
    this.errors = const [],
  });

  factory ValidationResult.success() {
    return const ValidationResult(isValid: true);
  }

  factory ValidationResult.failure(List<String> errors) {
    return ValidationResult(isValid: false, errors: errors);
  }
}

class SessionValidator {
  /// Validate coffee details
  ValidationResult validateCoffeeDetails(Coffee coffee) {
    final errors = <String>[];

    if (coffee.name.isEmpty) {
      errors.add('Coffee name is required');
    }

    if (coffee.roaster.isEmpty) {
      errors.add('Roaster name is required');
    }

    if (coffee.varieties.isEmpty) {
      errors.add('At least one variety is required');
    }

    if (coffee.origins.isEmpty) {
      errors.add('At least one origin is required');
    }

    if (!coffee.validate()) {
      errors.add('Coffee validation failed');
    }

    return errors.isEmpty
        ? ValidationResult.success()
        : ValidationResult.failure(errors);
  }

  /// Validate tasting note
  ValidationResult validateTastingNote(TastingNote note) {
    final errors = <String>[];

    if (!note.isComplete()) {
      errors.add('All 8 attributes must be rated');
    }

    // Validate each rating
    for (final rating in note.ratings.values) {
      if (!rating.isValid()) {
        errors.add('Invalid rating value for ${rating.attribute.name}');
      }
    }

    return errors.isEmpty
        ? ValidationResult.success()
        : ValidationResult.failure(errors);
  }

  /// Validate session can be started
  ValidationResult validateSessionStart(TastingSession session) {
    final errors = <String>[];

    if (session.status != SessionStatus.created) {
      errors.add('Session can only be started from created status');
    }

    if (session.coffees.isEmpty) {
      errors.add('Session must have at least one coffee');
    }

    if (session.type == SessionType.group && session.sessionCode == null) {
      errors.add('Group sessions must have a session code');
    }

    return errors.isEmpty
        ? ValidationResult.success()
        : ValidationResult.failure(errors);
  }
}

