import 'package:flutter/material.dart';
import 'package:ankur_portfolio/themes/app.themes.dart';

class ThemeProvider extends ChangeNotifier {
  // Default to your current portfolio theme
  AppThemePalette _currentTheme = AppThemes.CURRENT_THEME;

  AppThemePalette get currentTheme => _currentTheme;
  ThemeData get materialTheme => _currentTheme.toMaterialTheme();

  void setTheme(AppThemePalette newTheme) {
    if (_currentTheme.TYPE == newTheme.TYPE) return;
    _currentTheme = newTheme;
    notifyListeners();
  }
}