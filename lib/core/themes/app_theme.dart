import 'package:flutter/material.dart';

import 'constants/app_colors.dart';

class AppTheme {
  static final ThemeData theme = ThemeData(
    useMaterial3: true,
    fontFamily: 'SourceSans3',

    // Text Theme
    textTheme: TextTheme(
      bodyMedium: const TextStyle(
        color: Colors.white,
        fontSize: 17,
        fontWeight: FontWeight.bold,
      ),
    ).apply(bodyColor: Colors.white, displayColor: Colors.white),

    // Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.greenColorScheme.primary,
        foregroundColor: Colors.white,
        shape: StadiumBorder(),
        textStyle: TextStyle(
          fontFamily: 'SourceSans3',
          fontWeight: FontWeight.w900,
          fontSize: 20,
        ),
        // fixedSize: Size(350, 55),
        shadowColor: Colors.transparent,
      ),
    ),

    // Text Field Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white.withOpacity(0),
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),

      // Hint Style
      hintStyle: TextStyle(
        color: Colors.white.withOpacity(0.5),
        fontFamily: 'SourceSans3',
      ),

      // Text Field Shape
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: Colors.white),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: Colors.white),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: Colors.white),
      ),
    ),

    // Text Selection Theme
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: Colors.white,
      selectionHandleColor: AppColors.blueColorScheme.onPrimary,
      selectionColor: Colors.blue.withOpacity(0.5),
    ),
  );
}
