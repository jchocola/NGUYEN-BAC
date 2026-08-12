import 'package:flutter/material.dart';

import '../colors/app_colors.dart';
import '../colors/app_gradients.dart';
import 'gradient_text.dart';

/// A small pulsing neon dot used with overlines (DESIGN.md typography).
class NeonDot extends StatefulWidget {
  final Color color;
  final double size;

  const NeonDot({super.key, this.color = AppColors.tertiary, this.size = 8});

  @override
  State<NeonDot> createState() => _NeonDotState();
}

class _NeonDotState extends State<NeonDot> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = Curves.easeInOut.transform(_controller.value);
        return Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            color: widget.color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: widget.color.withValues(alpha: 0.3 + 0.7 * t),
                blurRadius: 4 + 6 * t,
                spreadRadius: 0.5 + 1.5 * t,
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Overline row: neon dot + small uppercase label (label-sm style).
class Overline extends StatelessWidget {
  final String text;
  final Color? color;

  const Overline(this.text, {super.key, this.color});

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelSmall;
    final effectiveColor = color ?? Theme.of(context).colorScheme.primary;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        NeonDot(color: effectiveColor),
        const SizedBox(width: 10),
        Text(
          text.toUpperCase(),
          style: style?.copyWith(color: effectiveColor, letterSpacing: 2.4),
        ),
      ],
    );
  }
}

/// Section heading: overline + title (optionally gradient).
class SectionTitle extends StatelessWidget {
  final String overline;
  final String title;
  final bool gradientTitle;
  final TextAlign align;
  final String? subtitle;
  final Color? overlineColor;

  const SectionTitle({
    super.key,
    required this.overline,
    required this.title,
    this.subtitle,
    this.gradientTitle = true,
    this.align = TextAlign.left,
    this.overlineColor,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final cross = align == TextAlign.center
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start;

    Widget titleWidget = Text(
      title,
      textAlign: align,
      style: textTheme.headlineLarge?.copyWith(fontSize: 40),
    );
    if (gradientTitle) {
      titleWidget = GradientText(
        title,
        gradient: AppGradients.textBrand,
        textAlign: align,
        style: textTheme.headlineLarge?.copyWith(fontSize: 40),
      );
    }

    return Column(
      crossAxisAlignment: cross,
      mainAxisSize: MainAxisSize.min,
      children: [
        Overline(overline, color: overlineColor ?? AppColors.primary),
        const SizedBox(height: 16),
        titleWidget,
        if (subtitle != null) ...[
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              subtitle!,
              textAlign: align,
              style: textTheme.bodyLarge,
            ),
          ),
        ],
      ],
    );
  }
}
