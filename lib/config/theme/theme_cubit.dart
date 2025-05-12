import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

import 'style.dart';

enum ThemeState { light, dark }

final Map<ThemeState, ThemeData> _themeData = {
  ThemeState.light: Style.light,
  ThemeState.dark: Style.dark,
};

class ThemeCubit extends HydratedCubit<ThemeState> {
  static const defaultTheme = ThemeState.light;

  ThemeCubit() : super(defaultTheme);

  @override
  ThemeState? fromJson(Map<String, dynamic> json) =>
      ThemeState.values[json['value']];

  @override
  Map<String, dynamic>? toJson(ThemeState state) {
    return {
      'value': state.index,
    };
  }

  ThemeState get theme => state;

  void setTheme(ThemeState themeState) => emit(themeState);

  ThemeMode get themeMode {
    switch (state) {
      case ThemeState.light:
        return ThemeMode.light;
      case ThemeState.dark:
        return ThemeMode.dark;
      default:
        return ThemeMode.light;
    }
  }

  /// Default light theme
  ThemeData get lightTheme => _themeData[ThemeState.light]!;

  /// Default dark theme
  ThemeData get darkTheme => _themeData[ThemeState.dark]!;
}
