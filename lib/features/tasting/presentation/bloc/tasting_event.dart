/// Tasting Events
/// 
/// Events for tasting notes BLoC

import 'package:equatable/equatable.dart';
import '../../domain/entities/attribute_type.dart';
import '../../domain/entities/rating.dart';

abstract class TastingEvent extends Equatable {
  const TastingEvent();

  @override
  List<Object?> get props => [];
}

class SubmitTastingNoteRequested extends TastingEvent {
  final String sessionId;
  final String coffeeId;
  final String userId;
  final List<Rating> ratings;
  final String? notes;

  const SubmitTastingNoteRequested({
    required this.sessionId,
    required this.coffeeId,
    required this.userId,
    required this.ratings,
    this.notes,
  });

  @override
  List<Object?> get props => [sessionId, coffeeId, userId, ratings, notes];
}

class UpdateRatingRequested extends TastingEvent {
  final AttributeType attribute;
  final int value;

  const UpdateRatingRequested({
    required this.attribute,
    required this.value,
  });

  @override
  List<Object?> get props => [attribute, value];
}

class UpdateNotesRequested extends TastingEvent {
  final String notes;

  const UpdateNotesRequested({required this.notes});

  @override
  List<Object?> get props => [notes];
}

class LoadTastingNoteRequested extends TastingEvent {
  final String sessionId;
  final String coffeeId;
  final String userId;

  const LoadTastingNoteRequested({
    required this.sessionId,
    required this.coffeeId,
    required this.userId,
  });

  @override
  List<Object?> get props => [sessionId, coffeeId, userId];
}

