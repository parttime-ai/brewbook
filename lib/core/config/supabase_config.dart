/// Supabase Configuration
/// 
/// Centralized configuration for Supabase client
/// In production, these should come from environment variables

class SupabaseConfig {
  // TODO: Replace with actual values or load from environment
  static const String url = 'YOUR_SUPABASE_URL';
  static const String anonKey = 'YOUR_SUPABASE_ANON_KEY';
  
  // Table names
  static const String sessionsTable = 'tasting_sessions';
  static const String coffeesTable = 'coffees';
  static const String tastingNotesTable = 'tasting_notes';
  static const String usersTable = 'users';
  static const String ratingsTable = 'ratings';
}

