import 'package:flutter/material.dart';

/// Lightweight tech-glyph descriptor used for technology badges.
class TechGlyph {
  final String label;
  final Color color;

  const TechGlyph(this.label, this.color);
}

/// Central place for technology marks (RULE.md §22).
/// These are designed text marks (not random Unicode symbols) rendered in
/// brand-colored rounded tiles.
class AppIcons {
  AppIcons._();

  static const TechGlyph flutter = TechGlyph('Fl', Color(0xFF54C5F8));
  static const TechGlyph dart = TechGlyph('Da', Color(0xFF0175C2));
  static const TechGlyph firebase = TechGlyph('Fb', Color(0xFFFFCA28));
  static const TechGlyph git = TechGlyph('Gi', Color(0xFFF05032));
  static const TechGlyph github = TechGlyph('GH', Color(0xFFE1E2EB));
  static const TechGlyph figma = TechGlyph('Fg', Color(0xFFA259FF));
  static const TechGlyph docker = TechGlyph('Dk', Color(0xFF2496ED));
  static const TechGlyph vscode = TechGlyph('VS', Color(0xFF007ACC));
  static const TechGlyph androidStudio = TechGlyph('AS', Color(0xFF3DDC84));
  static const TechGlyph postman = TechGlyph('Po', Color(0xFFFF6C37));
  static const TechGlyph jira = TechGlyph('Jr', Color(0xFF2684FF));
  static const TechGlyph notion = TechGlyph('Nn', Color(0xFFE1E2EB));
  static const TechGlyph riverpod = TechGlyph('Rp', Color(0xFFFF6F61));
  static const TechGlyph bloc = TechGlyph('Bc', Color(0xFF5B21B6));
  static const TechGlyph provider = TechGlyph('Pr', Color(0xFF4E9CD6));
  static const TechGlyph api = TechGlyph('API', Color(0xFF9DE429));
  static const TechGlyph cloudFirestore = TechGlyph('CF', Color(0xFFFFCA28));
  static const TechGlyph hive = TechGlyph('Hv', Color(0xFFFFCA28));
  static const TechGlyph charts = TechGlyph('Ch', Color(0xFF92D9FF));
  static const TechGlyph web = TechGlyph('Wb', Color(0xFF54C5F8));
  static const TechGlyph responsive = TechGlyph('R', Color(0xFF92D9FF));

  static const Map<String, TechGlyph> _map = {
    'flutter': flutter,
    'dart': dart,
    'firebase': firebase,
    'git': git,
    'github': github,
    'figma': figma,
    'docker': docker,
    'vscode': vscode,
    'android_studio': androidStudio,
    'postman': postman,
    'jira': jira,
    'notion': notion,
    'riverpod': riverpod,
    'bloc': bloc,
    'provider': provider,
    'api': api,
    'cloud_firestore': cloudFirestore,
    'hive': hive,
    'charts': charts,
    'web': web,
    'responsive': responsive,
  };

  /// Resolves a glyph by key; falls back to a generic mark.
  static TechGlyph of(String key) =>
      _map[key] ?? const TechGlyph('•', Colors.white);
}
