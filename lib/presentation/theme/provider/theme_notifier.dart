import 'package:flutter/material.dart';
import 'package:market/domain/enums/theme_type.dart';

class ThemeNotifier extends ChangeNotifier {
  ThemeType _currentTheme = ThemeType.system;

  ThemeType get currentTheme => _currentTheme;

  void setTheme(ThemeType theme) {
    _currentTheme = theme;
    notifyListeners();
  }

  bool get isLight => _currentTheme == ThemeType.light;
}
