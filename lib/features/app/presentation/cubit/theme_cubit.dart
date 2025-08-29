import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

class ThemeCubit extends HydratedCubit<ThemeMode> {
  ThemeCubit() : super(defaultThemeMode);
  static const defaultThemeMode = ThemeMode.light;

  @override
  ThemeMode? fromJson(Map<String, dynamic> json) {
    print('ThemeMode## ' + json['themeMode']);
    print('ThemeMode##** ' + ThemeMode.light.name);
    return json['themeMode'] == ThemeMode.light.name
        ? ThemeMode.light
        : ThemeMode.dark;
  }

  void updateTheme(ThemeMode? mode) {
    print('Theme change $mode');
    if (mode != null) emit(mode);
  }

  @override
  Map<String, dynamic>? toJson(ThemeMode state) {
    return <String, String>{'themeMode': state.name};
  }
}
