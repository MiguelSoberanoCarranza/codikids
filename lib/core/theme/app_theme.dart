import 'package:flutter/material.dart';

/// App Theme for CodiKids
///
/// Child-friendly color palette and text styles optimized for ages 5-7.
/// Large touch targets, bright but not overwhelming colors, and clear
/// visual hierarchy.

class AppTheme {
  // Primary colors - friendly and inviting
  static const Color primaryColor = Color(0xFF6C63FF); // Soft purple
  static const Color primaryDark = Color(0xFF5046E5);
  static const Color primaryLight = Color(0xFFB8B3FF);

  // Secondary colors - playful and energetic
  static const Color secondaryColor = Color(0xFFFF6B6B); // Coral
  static const Color accentColor = Color(0xFF4ECDC4); // Teal
  static const Color successColor = Color(0xFF6BCB77); // Green
  static const Color warningColor = Color(0xFFFFD93D); // Yellow

  // Background colors
  static const Color backgroundColor = Color(0xFFF8F9FA);
  static const Color surfaceColor = Colors.white;
  static const Color gridBackground = Color(0xFFE8E8E8);

  // Text colors
  static const Color textPrimary = Color(0xFF2D3436);
  static const Color textSecondary = Color(0xFF636E72);
  static const Color textLight = Colors.white;

  // Command block colors
  static const Color moveColor = Color(0xFF74B9FF); // Blue
  static const Color turnLeftColor = Color(0xFFFD79A8); // Pink
  static const Color turnRightColor = Color(0xFF00B894); // Mint
  static const Color loopColor = Color(0xFFE17055); // Orange
  static const Color deleteColor = Color(0xFF636E72); // Gray

  // Dark theme colors
  static const Color darkBackground = Color(0xFF2D3436);
  static const Color darkSurface = Color(0xFF636E72);

  // Button sizes for little fingers (minimum 48x48 for accessibility)
  static const double buttonSize = 64.0;
  static const double smallButtonSize = 48.0;
  static const double iconSize = 32.0;
  static const double largeIconSize = 48.0;

  // Spacing
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXL = 32.0;

  // Border radius
  static const double borderRadiusS = 8.0;
  static const double borderRadiusM = 16.0;
  static const double borderRadiusL = 24.0;

  // Shadow
  static List<BoxShadow> get softShadow => [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ];

  static List<BoxShadow> get mediumShadow => [
        BoxShadow(
          color: Colors.black.withOpacity(0.15),
          blurRadius: 12,
          offset: const Offset(0, 6),
        ),
      ];

  // Text styles optimized for children
  static TextStyle get titleLarge => const TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: textPrimary,
        height: 1.2,
      );

  static TextStyle get titleMedium => const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: textPrimary,
        height: 1.3,
      );

  static TextStyle get titleSmall => const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        height: 1.3,
      );

  static TextStyle get bodyLarge => const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.normal,
        color: textPrimary,
        height: 1.4,
      );

  static TextStyle get bodyMedium => const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: textPrimary,
        height: 1.4,
      );

  static TextStyle get bodySmall => const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: textSecondary,
        height: 1.4,
      );

  static TextStyle get buttonText => const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: textLight,
        letterSpacing: 0.5,
      );

  // Light Theme
  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        primaryColor: primaryColor,
        scaffoldBackgroundColor: backgroundColor,
        colorScheme: const ColorScheme.light(
          primary: primaryColor,
          secondary: secondaryColor,
          surface: surfaceColor,
          background: backgroundColor,
          onPrimary: textLight,
          onSecondary: textLight,
          onSurface: textPrimary,
          onBackground: textPrimary,
          error: secondaryColor,
        ),
        textTheme: TextTheme(
          displayLarge: titleLarge,
          displayMedium: titleMedium,
          displaySmall: titleSmall,
          bodyLarge: bodyLarge,
          bodyMedium: bodyMedium,
          bodySmall: bodySmall,
          labelLarge: buttonText,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: textLight,
            padding: const EdgeInsets.symmetric(
              horizontal: spacingL,
              vertical: spacingM,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadiusM),
            ),
            textStyle: buttonText,
          ),
        ),
        cardTheme: CardThemeData(
          color: surfaceColor,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadiusM),
          ),
        ),
      );

  // Dark Theme (optional for eye comfort)
  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primaryColor: primaryLight,
        scaffoldBackgroundColor: darkBackground,
        colorScheme: const ColorScheme.dark(
          primary: primaryLight,
          secondary: secondaryColor,
          surface: darkSurface,
          background: darkBackground,
          onPrimary: textPrimary,
          onSecondary: textLight,
          onSurface: textLight,
          onBackground: textLight,
          error: secondaryColor,
        ),
      );

  AppTheme._();
}
