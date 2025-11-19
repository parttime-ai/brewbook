/// Tasting Notes BLoC
/// 
/// Manages tasting note state and handles tasting events
/// Connects presentation layer with tasting use cases

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/submit_tasting_note_usecase.dart';
import '../../domain/repositories/tasting_note_repository.dart';
import '../../domain/entities/attribute_type.dart';
import '../../domain/entities/rating.dart';
import 'tasting_event.dart';
import 'tasting_state.dart';

class TastingBloc extends Bloc<TastingEvent, TastingState> {
  final SubmitTastingNoteUseCase _submitTastingNoteUseCase;
  final ITastingNoteRepository _tastingNoteRepository;

  TastingBloc({
    required SubmitTastingNoteUseCase submitTastingNoteUseCase,
    required ITastingNoteRepository tastingNoteRepository,
  })  : _submitTastingNoteUseCase = submitTastingNoteUseCase,
        _tastingNoteRepository = tastingNoteRepository,
        super(const TastingInitial()) {
    on<SubmitTastingNoteRequested>(_onSubmitTastingNoteRequested);
    on<UpdateRatingRequested>(_onUpdateRatingRequested);
    on<UpdateNotesRequested>(_onUpdateNotesRequested);
    on<LoadTastingNoteRequested>(_onLoadTastingNoteRequested);
  }

  Future<void> _onSubmitTastingNoteRequested(
    SubmitTastingNoteRequested event,
    Emitter<TastingState> emit,
  ) async {
    emit(TastingLoading(
      ratings: state.ratings,
      notes: state.notes,
    ));

    try {
      // Convert ratings list to Map<AttributeType, Rating>
      final ratingsMap = <AttributeType, Rating>{};
      for (final rating in event.ratings) {
        ratingsMap[rating.attribute] = rating;
      }

      final response = await _submitTastingNoteUseCase.execute(
        SubmitTastingNoteRequest(
          sessionId: event.sessionId,
          coffeeId: event.coffeeId,
          userId: event.userId,
          ratings: ratingsMap,
          impressionText: event.notes,
        ),
      );

      if (response.success && response.note != null) {
        emit(TastingNoteSubmitted(
          note: response.note!,
          ratings: state.ratings,
          notes: state.notes,
        ));
      } else {
        emit(TastingError(
          message: response.errorMessage ?? 'Failed to submit tasting note',
          ratings: state.ratings,
          notes: state.notes,
        ));
      }
    } catch (e) {
      emit(TastingError(
        message: e.toString(),
        ratings: state.ratings,
        notes: state.notes,
      ));
    }
  }

  void _onUpdateRatingRequested(
    UpdateRatingRequested event,
    Emitter<TastingState> emit,
  ) {
    final updatedRatings = Map<AttributeType, int>.from(state.ratings);
    updatedRatings[event.attribute] = event.value;

    emit(TastingInitial(
      ratings: updatedRatings,
      notes: state.notes,
    ));
  }

  void _onUpdateNotesRequested(
    UpdateNotesRequested event,
    Emitter<TastingState> emit,
  ) {
    emit(TastingInitial(
      ratings: state.ratings,
      notes: event.notes,
    ));
  }

  Future<void> _onLoadTastingNoteRequested(
    LoadTastingNoteRequested event,
    Emitter<TastingState> emit,
  ) async {
    emit(TastingLoading(
      ratings: state.ratings,
      notes: state.notes,
    ));

    try {
      // Find all notes for session and user, then filter by coffeeId
      final notes = await _tastingNoteRepository.findBySessionAndUser(
        event.sessionId,
        event.userId,
      );

      final note = notes.firstWhere(
        (n) => n.coffeeId == event.coffeeId,
        orElse: () => throw Exception('Note not found'),
      );

      // Convert ratings map to int map
      final ratingsMap = <AttributeType, int>{};
      for (final entry in note.ratings.entries) {
        ratingsMap[entry.key] = entry.value.value;
      }

      emit(TastingNoteLoaded(
        note: note,
        ratings: ratingsMap,
        notes: note.impressionText ?? '',
      ));
    } catch (e) {
      // If note not found, emit initial state
      if (e.toString().contains('Note not found')) {
        emit(TastingInitial(
          ratings: state.ratings,
          notes: state.notes,
        ));
      } else {
        emit(TastingError(
          message: e.toString(),
          ratings: state.ratings,
          notes: state.notes,
        ));
      }
    }
  }
}

