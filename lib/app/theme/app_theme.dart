import 'package:flutter/material.dart';

import 'dark_theme.dart';
import 'light_theme.dart';

/// Theme facade — exposes light and dark themes to the app.
class AppTheme {
  AppTheme._();

  static ThemeData get light => LightTheme.theme;
  static ThemeData get dark => DarkTheme.theme;
}
