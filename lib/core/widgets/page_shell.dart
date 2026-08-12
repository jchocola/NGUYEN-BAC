import 'package:flutter/material.dart';

import '../colors/app_colors.dart';
import '../responsive/responsive.dart';
import 'app_drawer.dart';
import 'app_footer.dart';
import 'app_navigation.dart';

/// Ambient background: fixed gradient blobs behind every page.
/// Adapts to the active theme (dark / light).
class AppBackground extends StatelessWidget {
  const AppBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final scheme = Theme.of(context).colorScheme;

    // Base page gradient.
    final baseGradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: isDark
          ? [
              AppColors.surfaceContainerLowest,
              AppColors.background,
              AppColors.surfaceContainerLowest,
            ]
          : [
              AppColors.lightSurfaceContainerLowest,
              AppColors.lightBackground,
              AppColors.lightSurfaceContainerLowest,
            ],
    );

    // Neon glow blobs (softer in light mode).
    RadialGradient glow(Color core, {required double alpha}) => RadialGradient(
      colors: [
        core.withValues(alpha: alpha),
        core.withValues(alpha: 0.0),
      ],
      stops: const [0.0, 1.0],
    );

    final glowAlpha = isDark ? 0.33 : 0.14;

    return Positioned.fill(
      child: Stack(
        children: [
          DecoratedBox(decoration: BoxDecoration(gradient: baseGradient)),
          // Cyan glow (top-right)
          Positioned(
            top: -120,
            right: -100,
            child: Container(
              width: 420,
              height: 420,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: glow(AppColors.primaryContainer, alpha: glowAlpha),
              ),
            ),
          ),
          // Purple glow (mid-left)
          Positioned(
            top: 420,
            left: -140,
            child: Container(
              width: 360,
              height: 360,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: glow(AppColors.secondaryContainer, alpha: glowAlpha),
              ),
            ),
          ),
          // Lime glow (bottom-right)
          Positioned(
            bottom: -140,
            right: -80,
            child: Container(
              width: 380,
              height: 380,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: glow(AppColors.tertiaryContainer, alpha: glowAlpha),
              ),
            ),
          ),
          // Subtle grid overlay for the "terminal" feel
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _GridPainter(
                  color: scheme.outlineVariant.withValues(
                    alpha: isDark ? 0.25 : 0.35,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  final Color color;

  const _GridPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 0.5;

    const spacing = 48.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _GridPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Standard page wrapper: fixed nav + drawer + scrollable content + footer.
class PageShell extends StatelessWidget {
  final Widget child;
  final bool showCta;

  const PageShell({super.key, required this.child, this.showCta = true});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    return Scaffold(
      drawer: isDesktop ? null : const AppDrawer(),
      body: Stack(
        children: [
          const AppBackground(),
          Column(
            children: [
              const AppNavigation(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 40),
                  child: Column(
                    children: [
                      child,
                      if (showCta) const ContactCta(),
                      const AppFooter(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
