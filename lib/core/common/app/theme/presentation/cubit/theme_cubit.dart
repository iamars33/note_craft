import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:note_craft/core/common/app/theme/domain/entities/app_theme.dart';
import 'package:note_craft/core/common/app/theme/domain/use_cases/get_theme.dart';
import 'package:note_craft/core/common/app/theme/domain/use_cases/set_theme.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit({required GetTheme getTheme, required SetTheme setTheme})
    : _getTheme = getTheme,
      _setTheme = setTheme,
      super(ThemeState(AppTheme.light, _initialLightTheme)) {
    loadTheme();
  }

  final GetTheme _getTheme;
  final SetTheme _setTheme;

  static final ThemeData _initialLightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: const Color(0xFFFFF9EC),
    colorScheme: const ColorScheme.light(
      brightness: Brightness.light,
      primary: Color(0xFF3366CC),
      onPrimary: Color(0xFFFFFFFF),
      primaryContainer: Color(0xFF89A7F5),
      surface: Color(0xFFFFF9EC),
      surfaceContainerHighest: Color(0xFFF8F3E9),
      onSurface: Color(0xFF312E2B),
      onSurfaceVariant: Color(0xFF7A6F69),
      outline: Color(0xFFBDB2AA),
      error: Color(0xFFDC3545),
      onError: Color(0xFF000000),
    ),
  );

  void loadTheme() async {
    final theme = await _getTheme();
    emit(ThemeState(theme, _mapThemeData(theme)));
  }

  void toggleTheme() async {
    final isDark = state.appTheme == AppTheme.light;
    final newTheme = isDark ? AppTheme.dark : AppTheme.light;
    await _setTheme(newTheme);
    emit(ThemeState(newTheme, _mapThemeData(newTheme)));
  }

  ThemeData _mapThemeData(AppTheme appTheme) {
    if (appTheme == AppTheme.dark) {
      return ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF181C22),
        colorScheme: const ColorScheme.dark(
          brightness: Brightness.dark,
          primary: Color(0xFFFFF9EC),
          onPrimary: Color(0xFF253860),
          primaryContainer: Color(0xFF253860),
          surface: Color(0xFF181C22),
          surfaceContainerHighest: Color(0xFF2A2E3B),
          onSurface: Color(0xFFFAF7F0),
          onSurfaceVariant: Color(0xFFB8C1CC),
          outline: Color(0xFF4A5768),
          error: Color(0xFFFF6F61),
          onError: Color(0xFF000000),
        ),
      );
    } else {
      return _initialLightTheme;
    }
  }
}
