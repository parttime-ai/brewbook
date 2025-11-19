/// Supabase Configuration
/// 
/// Centralized configuration for Supabase client
/// Loads credentials from environment variables via .env file or system environment

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'platform_helper.dart';

class SupabaseConfig {
  /// Supabase project URL
  /// Loaded from SUPABASE_URL environment variable
  /// For web: use build-time environment variables or window.location
  /// For mobile/desktop: use .env file or system environment variables
  static String get url {
    // Try dotenv first (from .env file)
    var envUrl = dotenv.env['SUPABASE_URL'];
    
    // Try --dart-define flags (works on all platforms including web)
    if (envUrl == null || envUrl.isEmpty) {
      // ignore: undefined_prefixed_name
      final dartDefineUrl = const String.fromEnvironment('SUPABASE_URL');
      if (dartDefineUrl.isNotEmpty) {
        envUrl = dartDefineUrl;
      }
    }
    
    // If not found, try system environment variables (not available on web)
    if ((envUrl == null || envUrl.isEmpty) && !kIsWeb) {
      try {
        // Only try Platform.environment on non-web platforms
        // ignore: avoid_slow_async_io, undefined_prefixed_name
        envUrl = _getPlatformEnvironment()['SUPABASE_URL'];
      } catch (e) {
        // Platform.environment not available (web platform)
      }
    }
    
    // For web, provide helpful error message
    if (kIsWeb && (envUrl == null || envUrl.isEmpty)) {
      throw Exception(
        'SUPABASE_URL is not set for web platform.\n'
        'For Flutter Web, use --dart-define flags when running/building:\n'
        '  flutter run -d chrome --dart-define=SUPABASE_URL=your_url --dart-define=SUPABASE_ANON_KEY=your_key\n'
        'Or when building:\n'
        '  flutter build web --dart-define=SUPABASE_URL=your_url --dart-define=SUPABASE_ANON_KEY=your_key',
      );
    }
    
    if (envUrl == null || envUrl.isEmpty) {
      throw Exception(
        'SUPABASE_URL is not set.\n'
        'Please create a .env file in the project root with:\n'
        'SUPABASE_URL=your_supabase_project_url\n'
        'Or set it as a system environment variable.',
      );
    }
    return envUrl;
  }

  /// Supabase anonymous key
  /// Loaded from SUPABASE_ANON_KEY environment variable
  static String get anonKey {
    // Try dotenv first (from .env file)
    var envKey = dotenv.env['SUPABASE_ANON_KEY'];
    
    // Try --dart-define flags (works on all platforms including web)
    if (envKey == null || envKey.isEmpty) {
      // ignore: undefined_prefixed_name
      final dartDefineKey = const String.fromEnvironment('SUPABASE_ANON_KEY');
      if (dartDefineKey.isNotEmpty) {
        envKey = dartDefineKey;
      }
    }
    
    // If not found, try system environment variables (not available on web)
    if ((envKey == null || envKey.isEmpty) && !kIsWeb) {
      try {
        // Only try Platform.environment on non-web platforms
        // ignore: avoid_slow_async_io, undefined_prefixed_name
        envKey = _getPlatformEnvironment()['SUPABASE_ANON_KEY'];
      } catch (e) {
        // Platform.environment not available (web platform)
      }
    }
    
    // For web, provide helpful error message
    if (kIsWeb && (envKey == null || envKey.isEmpty)) {
      throw Exception(
        'SUPABASE_ANON_KEY is not set for web platform.\n'
        'For Flutter Web, use --dart-define flags when running/building:\n'
        '  flutter run -d chrome --dart-define=SUPABASE_URL=your_url --dart-define=SUPABASE_ANON_KEY=your_key\n'
        'Or when building:\n'
        '  flutter build web --dart-define=SUPABASE_URL=your_url --dart-define=SUPABASE_ANON_KEY=your_key',
      );
    }
    
    if (envKey == null || envKey.isEmpty) {
      throw Exception(
        'SUPABASE_ANON_KEY is not set.\n'
        'Please create a .env file in the project root with:\n'
        'SUPABASE_ANON_KEY=your_supabase_anon_key\n'
        'Or set it as a system environment variable.',
      );
    }
    return envKey;
  }

  // Table names
  static const String sessionsTable = 'tasting_sessions';
  static const String coffeesTable = 'coffees';
  static const String tastingNotesTable = 'tasting_notes';
  static const String ratingsTable = 'ratings';
  // Note: User data is stored in auth.users metadata, not a separate table

  /// Get platform environment variables (only works on non-web platforms)
  static Map<String, String> _getPlatformEnvironment() {
    if (kIsWeb) {
      return {};
    }
    // Use helper function that handles conditional imports
    return getPlatformEnvironment();
  }
}
