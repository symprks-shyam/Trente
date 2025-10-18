import 'package:flutter/material.dart';

ThemeData buildLightTheme() => ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: const Color(0xFFE0E0E0),
  primaryColor: const Color(0xFF212121),

  textTheme: TextTheme(
    titleMedium: TextStyle(
      color: const Color(0xFF212121),
      fontFamily: 'BreeSerif',
    ),
  ),
);

ThemeData buildDarkTheme() => ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color(0xFF212121),
  primaryColor: const Color(0xFFE0E0E0),
  textTheme: TextTheme(
    titleMedium: TextStyle(
      color: const Color(0xFFE0E0E0),
      fontFamily: 'BreeSerif',
    ),
  ),
);
