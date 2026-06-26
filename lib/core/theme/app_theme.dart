import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import 'app_color_scheme.dart';

class AppThemes with AppColorScheme {
  static ThemeData lightThemeData(BuildContext context) {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: AppColorScheme.primary,
      scaffoldBackgroundColor: AppColorScheme.scaffoldBackgroundColor,

      colorScheme: const ColorScheme.light(
        primary: AppColorScheme.primary,
        onPrimary: AppColorScheme.onPrimary,
        secondary: AppColorScheme.secondary,
        secondaryContainer: AppColorScheme.secondaryContainer,
        error: AppColorScheme.error,
      ),

      fontFamily: "Inter",

      textTheme: const TextTheme(
        titleLarge: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: AppColorScheme.secondary,
        ),
        titleMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: AppColorScheme.secondary,
        ),
        titleSmall: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: AppColorScheme.secondary,
        ),
        bodyLarge: TextStyle(fontSize: 16, color: AppColorScheme.secondary),
        bodyMedium: TextStyle(fontSize: 14, color: AppColorScheme.secondary),
        bodySmall: TextStyle(fontSize: 12, color: AppColorScheme.secondary),
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: AppColorScheme.secondary),
        titleTextStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColorScheme.secondary,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColorScheme.primary,
          foregroundColor: AppColorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConsts.rSmall),
          ),
        ),
      ),

      iconTheme: const IconThemeData(color: AppColorScheme.secondary),
    );
  }

  static ThemeData darkThemeData(BuildContext context) {
    return ThemeData(
      brightness: Brightness.dark,

      primaryColor: AppColorScheme.darkPrimary,

      scaffoldBackgroundColor: AppColorScheme.darkScaffoldBackground,

      colorScheme: const ColorScheme.dark(
        primary: AppColorScheme.darkPrimary,
        onPrimary: AppColorScheme.darkOnPrimary,

        secondary: AppColorScheme.darkSecondary,

        secondaryContainer: AppColorScheme.darkSecondaryContainer,

        surface: AppColorScheme.darkSurface,

        error: AppColorScheme.error,
      ),

      fontFamily: "Inter",

      textTheme: const TextTheme(
        titleLarge: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        titleMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
        titleSmall: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
        bodyLarge: TextStyle(fontSize: 16, color: Colors.white70),
        bodyMedium: TextStyle(fontSize: 14, color: Colors.white70),
        bodySmall: TextStyle(fontSize: 12, color: Colors.white60),
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColorScheme.darkPrimary,
          foregroundColor: AppColorScheme.darkOnPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConsts.rSmall),
          ),
        ),
      ),

      iconTheme: const IconThemeData(color: Colors.white),

      cardColor: AppColorScheme.darkSurface,

      dividerColor: Colors.white12,
    );
  }
}
