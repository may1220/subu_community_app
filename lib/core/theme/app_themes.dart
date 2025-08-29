import 'package:flutter/material.dart';
import 'package:vshop/core/utils/util.dart';

class AppTheme {
  final ColorScheme _colorScheme;
  AppTheme(this._colorScheme);
  ThemeData darkTheme() {
    return ThemeData(
        scaffoldBackgroundColor: _colorScheme.background,
        useMaterial3: true,
        colorScheme: _colorScheme,
        appBarTheme: AppBarTheme(
            titleTextStyle: TextStyle(
                color: _colorScheme.onSurface,
                fontSize: FontSize.s18,
                fontWeight: FontWeightManager.normal)));
  }

  ThemeData lightTheme() {
    return ThemeData(
        cardTheme: const CardTheme(surfaceTintColor: Colors.white),
        scaffoldBackgroundColor: _colorScheme.background,
        useMaterial3: true,
        colorScheme: _colorScheme,
        // fontFamily: 'atom-sans',
        appBarTheme: AppBarTheme(
            titleTextStyle: TextStyle(
                color: _colorScheme.onSurface,
                fontSize: FontSize.s18,
                fontWeight: FontWeightManager.normal)));
  }
}
