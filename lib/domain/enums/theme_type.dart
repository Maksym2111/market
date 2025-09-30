import 'package:flutter/material.dart';
import 'package:market/presentation/theme/app_theme.dart';

enum ThemeType {
  dark,
  light,
  system;

  ThemeData get themeType {
    return switch (this) {
      ThemeType.dark => AppTheme.darkTheme,
      ThemeType.light => AppTheme.lightTheme,
      ThemeType.system => throw UnimplementedError(),
    };
  }

  ThemeMode get themeMode {
    return switch (this) {
      ThemeType.dark => ThemeMode.dark,
      ThemeType.light => ThemeMode.light,
      ThemeType.system => ThemeMode.system,
    };
  }
}
