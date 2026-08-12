import 'package:flutter/material.dart';

import '../colors/app_colors.dart';

/// Wraps a child with a gentle hover lift + glow (DESIGN.md Level 3).
class HoverLift extends StatefulWidget {
  final Widget child;
  final double lift;
  final bool glow;
  final BorderRadius? radius;

  const HoverLift({
    super.key,
    required this.child,
    this.lift = 6,
    this.glow = true,
    this.radius,
  });

  @override
  State<HoverLift> createState() => _HoverLiftState();
}

class _HoverLiftState extends State<HoverLift> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _hovered ? -widget.lift : 0, 0),
        decoration: widget.glow && _hovered
            ? BoxDecoration(
                borderRadius: widget.radius ?? BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryContainer.withValues(alpha: 0.22),
                    blurRadius: 28,
                    offset: const Offset(0, 14),
                  ),
                ],
              )
            : null,
        child: widget.child,
      ),
    );
  }
}
