import 'package:flutter/material.dart';

import '../icons/app_icons.dart';

/// Rounded tile with a brand-colored glyph mark (used for tech/tools).
class TechGlyphTile extends StatelessWidget {
  final String iconKey;
  final double size;

  const TechGlyphTile({super.key, required this.iconKey, this.size = 44});

  @override
  Widget build(BuildContext context) {
    final glyph = AppIcons.of(iconKey);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            glyph.color.withValues(alpha: 0.25),
            glyph.color.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: glyph.color.withValues(alpha: 0.4)),
      ),
      child: Text(
        glyph.label,
        style: TextStyle(
          color: glyph.color,
          fontWeight: FontWeight.w800,
          fontSize: size * 0.32,
          letterSpacing: -0.5,
        ),
      ),
    );
  }
}
