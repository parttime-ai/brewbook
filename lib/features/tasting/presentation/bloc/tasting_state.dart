/// Tasting States
/// 
/// States for tasting notes BLoC

import 'package:equatable/equatable.dart';
import '../../domain/entities/attribute_type.dart';
import '../../domain/entities/tasting_note.dart';

abstract class TastingState extends Equatable {
  final Map<AttributeType, int> ratings;
  final String notes;

  const TastingState({
    this.ratings = const {},
    this.notes = '',
  });

  @override
  List<Object?> get props => [ratings, notes];
}

class TastingInitial extends TastingState {
  const TastingInitial({
    super.ratings = const {},
    super.notes = '',
  });
}

class TastingLoading extends TastingState {
  const TastingLoading({
    super.ratings = const {},
    super.notes = '',
  });
}

class TastingNoteLoaded extends TastingState {
  final TastingNote note;

  const TastingNoteLoaded({
    required this.note,
    super.ratings = const {},
    super.notes = '',
  });

  @override
  List<Object?> get props => [note, ...super.props];
}

class TastingNoteSubmitted extends TastingState {
  final TastingNote note;

  const TastingNoteSubmitted({
    required this.note,
    super.ratings = const {},
    super.notes = '',
  });

  @override
  List<Object?> get props => [note, ...super.props];
}

class TastingError extends TastingState {
  final String message;

  const TastingError({
    required this.message,
    super.ratings = const {},
    super.notes = '',
  });

  @override
  List<Object?> get props => [message, ...super.props];
}

