/// Supabase Tasting Note Repository Implementation
/// 
/// Infrastructure layer implementation of ITastingNoteRepository

import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/tasting_note.dart';
import '../../domain/repositories/tasting_note_repository.dart';
import '../models/tasting_note_model.dart';
import '../../../../core/config/supabase_config.dart';

class SupabaseTastingNoteRepository implements ITastingNoteRepository {
  final SupabaseClient _client;

  SupabaseTastingNoteRepository(this._client);

  @override
  Future<TastingNote> create(TastingNote note) async {
    try {
      final model = TastingNoteModel.fromDomain(note);
      final response = await _client
          .from(SupabaseConfig.tastingNotesTable)
          .insert(model.toJson())
          .select()
          .single();

      return TastingNoteModel.fromJson(response).toDomain();
    } catch (e) {
      throw Exception('Failed to create tasting note: $e');
    }
  }

  @override
  Future<List<TastingNote>> findBySessionAndUser(
    String sessionId,
    String userId,
  ) async {
    try {
      final response = await _client
          .from(SupabaseConfig.tastingNotesTable)
          .select()
          .eq('session_id', sessionId)
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      return response
          .map((item) => TastingNoteModel.fromJson(item).toDomain())
          .toList();
    } catch (e) {
      throw Exception('Failed to find notes by session and user: $e');
    }
  }

  @override
  Future<List<TastingNote>> findBySession(String sessionId) async {
    try {
      final response = await _client
          .from(SupabaseConfig.tastingNotesTable)
          .select()
          .eq('session_id', sessionId)
          .order('created_at', ascending: false);

      return response
          .map((item) => TastingNoteModel.fromJson(item).toDomain())
          .toList();
    } catch (e) {
      throw Exception('Failed to find notes by session: $e');
    }
  }

  @override
  Future<TastingNote?> findById(String id) async {
    try {
      final response = await _client
          .from(SupabaseConfig.tastingNotesTable)
          .select()
          .eq('id', id)
          .single();

      return TastingNoteModel.fromJson(response).toDomain();
    } catch (e) {
      if (e.toString().contains('PGRST116')) {
        return null;
      }
      throw Exception('Failed to find note by id: $e');
    }
  }

  @override
  Future<TastingNote> update(TastingNote note) async {
    try {
      final model = TastingNoteModel.fromDomain(note);
      final response = await _client
          .from(SupabaseConfig.tastingNotesTable)
          .update(model.toJson())
          .eq('id', note.id)
          .select()
          .single();

      return TastingNoteModel.fromJson(response).toDomain();
    } catch (e) {
      throw Exception('Failed to update tasting note: $e');
    }
  }

  @override
  Future<bool> delete(String id) async {
    try {
      await _client
          .from(SupabaseConfig.tastingNotesTable)
          .delete()
          .eq('id', id);
      return true;
    } catch (e) {
      throw Exception('Failed to delete tasting note: $e');
    }
  }
}

