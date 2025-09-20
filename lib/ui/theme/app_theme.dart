import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';

class AppTheme {
  // Color Palette
  static const Color primaryColor = Color(0xFF6366F1); // Indigo
  static const Color secondaryColor = Color(0xFF8B5CF6); // Purple
  static const Color accentColor = Color(0xFF06B6D4); // Cyan
  static const Color errorColor = Color(0xFFEF4444); // Red
  static const Color successColor = Color(0xFF10B981); // Green
  static const Color warningColor = Color(0xFFF59E0B); // Amber
  
  // Dark Theme Colors - Following Apple Design Guidelines
  static const Color darkBackground = Color(0xFF000000); // iOS system background
  static const Color darkSurface = Color(0xFF1C1C1E); // iOS secondary system background
  static const Color darkCard = Color(0xFF2C2C2E); // iOS tertiary system background
  static const Color darkText = Color(0xFFFFFFFF); // High contrast white
  static const Color darkTextSecondary = Color(0xFFEBEBF5); // iOS secondary label
  
  // Light Theme Colors - Following Apple Design Guidelines
  static const Color lightBackground = Color(0xFFF2F2F7); // iOS system background
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightText = Color(0xFF000000); // High contrast black
  static const Color lightTextSecondary = Color(0xFF3C3C43); // iOS secondary label

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.light,
        primary: primaryColor,
        secondary: secondaryColor,
        surface: lightSurface,
        background: lightBackground,
        error: errorColor,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: lightText,
        onBackground: lightText,
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: lightBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: lightSurface,
        foregroundColor: lightText,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: lightCard,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, AppConstants.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          ),
          elevation: 2,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          minimumSize: const Size(double.infinity, AppConstants.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          ),
          side: const BorderSide(color: primaryColor),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: lightCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          borderSide: const BorderSide(color: errorColor),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppConstants.defaultPadding,
          vertical: AppConstants.defaultPadding,
        ),
      ),
      textTheme: TextTheme(
        // Apple Guidelines: Clear hierarchy with proper contrast
        headlineLarge: TextStyle(
          fontSize: 34, // iOS Large Title
          fontWeight: FontWeight.w700,
          color: lightText,
          height: 1.2, // Improved line height
          letterSpacing: -0.5,
        ),
        headlineMedium: TextStyle(
          fontSize: 28, // iOS Title 1
          fontWeight: FontWeight.w700,
          color: lightText,
          height: 1.2,
          letterSpacing: -0.3,
        ),
        headlineSmall: TextStyle(
          fontSize: 22, // iOS Title 2
          fontWeight: FontWeight.w600,
          color: lightText,
          height: 1.3,
          letterSpacing: -0.2,
        ),
        titleLarge: TextStyle(
          fontSize: 20, // iOS Title 3
          fontWeight: FontWeight.w600,
          color: lightText,
          height: 1.3,
        ),
        titleMedium: TextStyle(
          fontSize: 17, // iOS Headline
          fontWeight: FontWeight.w600,
          color: lightText,
          height: 1.3,
        ),
        bodyLarge: TextStyle(
          fontSize: 17, // iOS Body
          fontWeight: FontWeight.w400,
          color: lightText,
          height: 1.4, // Improved readability
        ),
        bodyMedium: TextStyle(
          fontSize: 15, // iOS Subheadline
          fontWeight: FontWeight.w400,
          color: lightText,
          height: 1.4,
        ),
        bodySmall: TextStyle(
          fontSize: 13, // iOS Footnote
          fontWeight: FontWeight.w400,
          color: lightTextSecondary,
          height: 1.4,
        ),
        labelLarge: TextStyle(
          fontSize: 17, // iOS Callout
          fontWeight: FontWeight.w400,
          color: lightText,
          height: 1.3,
        ),
        labelMedium: TextStyle(
          fontSize: 12, // iOS Caption 1
          fontWeight: FontWeight.w400,
          color: lightTextSecondary,
          height: 1.3,
        ),
        labelSmall: TextStyle(
          fontSize: 11, // iOS Caption 2 - minimum readable size
          fontWeight: FontWeight.w400,
          color: lightTextSecondary,
          height: 1.3,
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.dark,
        primary: primaryColor,
        secondary: secondaryColor,
        surface: darkSurface,
        background: darkBackground,
        error: errorColor,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: darkText,
        onBackground: darkText,
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: darkBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: darkSurface,
        foregroundColor: darkText,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: darkCard,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, AppConstants.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          ),
          elevation: 2,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          minimumSize: const Size(double.infinity, AppConstants.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          ),
          side: const BorderSide(color: primaryColor),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: darkCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          borderSide: const BorderSide(color: errorColor),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppConstants.defaultPadding,
          vertical: AppConstants.defaultPadding,
        ),
      ),
      textTheme: TextTheme(
        // Apple Guidelines: Clear hierarchy with proper contrast for dark mode
        headlineLarge: TextStyle(
          fontSize: 34, // iOS Large Title
          fontWeight: FontWeight.w700,
          color: darkText,
          height: 1.2, // Improved line height
          letterSpacing: -0.5,
        ),
        headlineMedium: TextStyle(
          fontSize: 28, // iOS Title 1
          fontWeight: FontWeight.w700,
          color: darkText,
          height: 1.2,
          letterSpacing: -0.3,
        ),
        headlineSmall: TextStyle(
          fontSize: 22, // iOS Title 2
          fontWeight: FontWeight.w600,
          color: darkText,
          height: 1.3,
          letterSpacing: -0.2,
        ),
        titleLarge: TextStyle(
          fontSize: 20, // iOS Title 3
          fontWeight: FontWeight.w600,
          color: darkText,
          height: 1.3,
        ),
        titleMedium: TextStyle(
          fontSize: 17, // iOS Headline
          fontWeight: FontWeight.w600,
          color: darkText,
          height: 1.3,
        ),
        bodyLarge: TextStyle(
          fontSize: 17, // iOS Body
          fontWeight: FontWeight.w400,
          color: darkText,
          height: 1.4, // Improved readability
        ),
        bodyMedium: TextStyle(
          fontSize: 15, // iOS Subheadline
          fontWeight: FontWeight.w400,
          color: darkText,
          height: 1.4,
        ),
        bodySmall: TextStyle(
          fontSize: 13, // iOS Footnote
          fontWeight: FontWeight.w400,
          color: darkTextSecondary,
          height: 1.4,
        ),
        labelLarge: TextStyle(
          fontSize: 17, // iOS Callout
          fontWeight: FontWeight.w400,
          color: darkText,
          height: 1.3,
        ),
        labelMedium: TextStyle(
          fontSize: 12, // iOS Caption 1
          fontWeight: FontWeight.w400,
          color: darkTextSecondary,
          height: 1.3,
        ),
        labelSmall: TextStyle(
          fontSize: 11, // iOS Caption 2 - minimum readable size
          fontWeight: FontWeight.w400,
          color: darkTextSecondary,
          height: 1.3,
        ),
      ),
    );
  }
}