import 'package:flutter/material.dart';

class AppColors {
  static final ColorScheme greenColorScheme = ColorScheme.fromSeed(
    brightness: Brightness.light,
    seedColor: const Color.fromARGB(255, 18, 140, 104),
  ).copyWith(primary: Color.fromARGB(255, 18, 140, 104));

  static final ColorScheme blueColorScheme =
      ColorScheme.fromSeed(
        brightness: Brightness.dark,
        seedColor: const Color.fromARGB(255, 18, 140, 104),
      ).copyWith(
        background: Color.fromARGB(255, 7, 20, 31),
        onBackground: Color.fromARGB(255, 10, 28, 45),
      );
}
