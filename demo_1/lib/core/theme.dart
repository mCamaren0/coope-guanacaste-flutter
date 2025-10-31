import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData themeDark = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.dark,
    ),
    cardTheme: CardThemeData(elevation: 8.0),
  );

  static final ThemeData themeLight = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.light,
    ),
    cardTheme: CardThemeData(elevation: 8.0),
  );
}
