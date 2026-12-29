import 'package:flutter/material.dart';

import 'dark_theme.dart';
import 'light_theme.dart';

export '../constants/app_colors.dart';
export '../constants/app_typography.dart';

abstract final class AppThemes {
  static final ThemeData light = buildLightTheme();
  static final ThemeData dark = buildDarkTheme();
}

/// Short helpers so you can write `context.colors`, `context.text`, and `context.background`.
extension ThemeShortcuts on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  Color get background => Theme.of(this).scaffoldBackgroundColor;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
