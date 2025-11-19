/// BrewBook Theme System
/// 
/// Extracted design tokens from HTML files in concept/ folder:
/// - landing_page.html
/// - home_page.html
/// - start_page.html
/// - registration.html
/// - create_session.html
/// - coffee_tasting.html
/// 
/// All colors, typography, spacing, and shadows match the HTML designs.

import 'package:flutter/material.dart';

/// Design tokens extracted from HTML files
class AppTheme {
  // Colors - extracted from :root CSS variables
  static const Color primary = Color(0xFF6B4F3A);
  static const Color primaryForeground = Color(0xFFFFFFFF);
  static const Color secondary = Color(0xFFC9A27A);
  static const Color secondaryForeground = Color(0xFFFFFFFF);
  static const Color accent = Color(0xFFC65D3E);
  static const Color accentForeground = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF6F2EC);
  static const Color cleanBeige = Color(0xFFF8F5F2);
  static const Color card = Color(0xFFFFFFFF);
  static const Color cardForeground = Color(0xFF0F172A);
  static const Color foreground = Color(0xFF0F172A);
  static const Color muted = Color(0xFFF6F2EC);
  static const Color mutedForeground = Color(0xFF0F172A);
  static const Color border = Color(0xFFEEEEEE);
  static const Color input = Color(0xFFFFFFFF);
  static const Color destructive = Color(0xFFEF4444);
  static const Color destructiveForeground = Color(0xFFFFFFFF);
  
  // Additional colors from HTML files
  static const Color darkRoast = Color(0xFF1B1B1B);
  static const Color accentCopper = Color(0xFFC28B62);
  static const Color latteCream = Color(0xFFF4EADA);
  static const Color coffeeBrown = Color(0xFF5A3E2B);
  
  // Border radius - from --radius: 12px
  static const double radius = 12.0;
  static const double radiusMd = 10.0; // calc(var(--radius) - 2px)
  static const double radiusSm = 8.0; // calc(var(--radius) - 4px)
  
  // Shadows - from --shadow: -2px 4px 12px 4px rgba(51,51,51,0.05)
  static const BoxShadow defaultShadow = BoxShadow(
    color: Color(0x0D333333),
    offset: Offset(-2, 4),
    blurRadius: 12,
    spreadRadius: 4,
  );
  
  // Spacing - extracted from Tailwind classes
  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;
  static const double spacing2xl = 48.0;
  
  // Typography - Font families from HTML
  static const String fontSans = 'Nunito';
  static const String fontSerif = 'CormorantGaramond';
  static const String fontMono = 'JetBrainsMono';
  
  /// Main theme data
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: primary,
        onPrimary: primaryForeground,
        secondary: secondary,
        onSecondary: secondaryForeground,
        error: destructive,
        onError: destructiveForeground,
        surface: card,
        onSurface: cardForeground,
      ),
      scaffoldBackgroundColor: background,
      fontFamily: fontSans,
      
      // AppBar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: card,
        foregroundColor: foreground,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
          color: foreground,
        ),
      ),
      
      // Card Theme
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
        shadowColor: defaultShadow.color,
      ),
      
      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: input,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: const BorderSide(color: accent, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: const BorderSide(color: destructive),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
      
      // Button Themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: accentForeground,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
          textStyle: textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: accent,
          side: const BorderSide(color: accent, width: 2),
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
          textStyle: textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: accent,
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
      ),
      
      // Text Theme
      textTheme: textTheme,
      
      // Icon Theme
      iconTheme: const IconThemeData(
        color: foreground,
        size: 24,
      ),
    );
  }
  
  /// Text Theme - extracted from HTML typography
  static TextTheme get textTheme {
    return TextTheme(
      displayLarge: const TextStyle(
        fontFamily: fontSans,
        fontSize: 48,
        fontWeight: FontWeight.bold,
        color: foreground,
        letterSpacing: -0.5,
      ),
      displayMedium: const TextStyle(
        fontFamily: fontSans,
        fontSize: 40,
        fontWeight: FontWeight.bold,
        color: foreground,
        letterSpacing: -0.5,
      ),
      displaySmall: const TextStyle(
        fontFamily: fontSans,
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: foreground,
      ),
      headlineLarge: const TextStyle(
        fontFamily: fontSans,
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: foreground,
      ),
      headlineMedium: const TextStyle(
        fontFamily: fontSans,
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: foreground,
      ),
      headlineSmall: const TextStyle(
        fontFamily: fontSans,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: foreground,
      ),
      titleLarge: const TextStyle(
        fontFamily: fontSans,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: foreground,
      ),
      titleMedium: const TextStyle(
        fontFamily: fontSans,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: foreground,
      ),
      titleSmall: const TextStyle(
        fontFamily: fontSans,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: foreground,
      ),
      bodyLarge: const TextStyle(
        fontFamily: fontSans,
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: foreground,
      ),
      bodyMedium: const TextStyle(
        fontFamily: fontSans,
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: foreground,
      ),
      bodySmall: const TextStyle(
        fontFamily: fontSans,
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: mutedForeground,
      ),
      labelLarge: const TextStyle(
        fontFamily: fontSans,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: foreground,
      ),
      labelMedium: const TextStyle(
        fontFamily: fontSans,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: foreground,
      ),
      labelSmall: const TextStyle(
        fontFamily: fontSans,
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: mutedForeground,
      ),
    );
  }
  
  /// Serif text style for headings (Cormorant Garamond)
  static TextStyle get serifHeading {
    return const TextStyle(
      fontFamily: fontSerif,
      fontWeight: FontWeight.w600,
      color: foreground,
    );
  }
  
  /// Mono text style for codes/technical text
  static TextStyle get monoText {
    return const TextStyle(
      fontFamily: fontMono,
      color: foreground,
    );
  }
}

