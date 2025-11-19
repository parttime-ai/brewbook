/// Platform Helper for Non-Web Platforms
/// 
/// Non-web implementation - uses dart:io Platform.environment

import 'dart:io';

Map<String, String> getPlatformEnvironment() {
  // ignore: avoid_slow_async_io
  return Platform.environment;
}

