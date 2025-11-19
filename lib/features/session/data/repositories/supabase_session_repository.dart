/// Supabase Session Repository Implementation
/// 
/// Infrastructure layer implementation of ISessionRepository
/// Handles all database operations for tasting sessions

import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/tasting_session.dart';
import '../../domain/repositories/session_repository.dart';
import '../../domain/entities/coffee.dart';
import '../models/session_model.dart';
import '../../../../core/config/supabase_config.dart';

class SupabaseSessionRepository implements ISessionRepository {
  final SupabaseClient _client;

  SupabaseSessionRepository(this._client);

  @override
  Future<TastingSession> create(TastingSession session) async {
    try {
      final model = SessionModel.fromDomain(session);
      final response = await _client
          .from(SupabaseConfig.sessionsTable)
          .insert(model.toJson())
          .select()
          .single();

      final createdModel = SessionModel.fromJson(response);
      // TODO: Fetch coffees by IDs
      final coffees = await _fetchCoffees(createdModel.coffeeIds);
      return createdModel.toDomain(coffees);
    } catch (e) {
      throw Exception('Failed to create session: $e');
    }
  }

  @override
  Future<TastingSession?> findById(String id) async {
    try {
      final response = await _client
          .from(SupabaseConfig.sessionsTable)
          .select()
          .eq('id', id)
          .single();

      final model = SessionModel.fromJson(response);
      final coffees = await _fetchCoffees(model.coffeeIds);
      return model.toDomain(coffees);
    } catch (e) {
      if (e.toString().contains('PGRST116')) {
        // No rows returned
        return null;
      }
      throw Exception('Failed to find session: $e');
    }
  }

  @override
  Future<TastingSession> update(TastingSession session) async {
    try {
      final model = SessionModel.fromDomain(session);
      final response = await _client
          .from(SupabaseConfig.sessionsTable)
          .update(model.toJson())
          .eq('id', session.id)
          .select()
          .single();

      final updatedModel = SessionModel.fromJson(response);
      final coffees = await _fetchCoffees(updatedModel.coffeeIds);
      return updatedModel.toDomain(coffees);
    } catch (e) {
      throw Exception('Failed to update session: $e');
    }
  }

  @override
  Future<bool> delete(String id) async {
    try {
      await _client
          .from(SupabaseConfig.sessionsTable)
          .delete()
          .eq('id', id);
      return true;
    } catch (e) {
      throw Exception('Failed to delete session: $e');
    }
  }

  @override
  Future<TastingSession?> findByCode(String code) async {
    try {
      final response = await _client
          .from(SupabaseConfig.sessionsTable)
          .select()
          .eq('session_code', code)
          .single();

      final model = SessionModel.fromJson(response);
      final coffees = await _fetchCoffees(model.coffeeIds);
      return model.toDomain(coffees);
    } catch (e) {
      if (e.toString().contains('PGRST116')) {
        // No rows returned
        return null;
      }
      throw Exception('Failed to find session by code: $e');
    }
  }

  @override
  Future<List<TastingSession>> findByUserId(String userId) async {
    try {
      final response = await _client
          .from(SupabaseConfig.sessionsTable)
          .select()
          .or('host_id.eq.$userId,participants.cs.{${userId}}')
          .order('created_at', ascending: false);

      final sessions = <TastingSession>[];
      for (final item in response) {
        final model = SessionModel.fromJson(item);
        final coffees = await _fetchCoffees(model.coffeeIds);
        sessions.add(model.toDomain(coffees));
      }
      return sessions;
    } catch (e) {
      throw Exception('Failed to find sessions by user: $e');
    }
  }

  Future<List<Coffee>> _fetchCoffees(List<String> coffeeIds) async {
    // TODO: Implement coffee fetching from Supabase
    // For now, return empty list - this should be implemented
    // when we create the coffee repository
    return [];
  }
}

