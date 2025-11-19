/// Platform Helper
/// 
/// Provides platform-specific environment variable access
/// Uses conditional exports to work on both web and non-web platforms

// Conditional export - exports the appropriate implementation based on platform
export 'platform_helper_io.dart' if (dart.library.html) 'platform_helper_stub.dart';
