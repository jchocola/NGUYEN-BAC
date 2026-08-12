import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../colors/app_colors.dart';
import '../colors/app_gradients.dart';
import '../constants/app_dimensions.dart';

/// Animated skill progress bar (DESIGN.md progress caps + gradient fill).
/// Animates 0 → target when it enters the viewport (RULE.md §27).
class SkillProgressBar extends StatefulWidget {
  final double value; // 0-100
  final Duration duration;
  final Curve curve;

  const SkillProgressBar({
    super.key,
    required this.value,
    this.duration = const Duration(milliseconds: 900),
    this.curve = Curves.easeOutCubic,
  });

  @override
  State<SkillProgressBar> createState() => _SkillProgressBarState();
}

class _SkillProgressBarState extends State<SkillProgressBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..forward();
    _animation = CurvedAnimation(parent: _controller, curve: widget.curve);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, _) {
        final progress = widget.value / 100 * _animation.value;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Track
            LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                return Stack(
                  children: [
                    Container(
                      height: AppDimensions.progressBarHeight,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerHighest.withValues(
                          alpha: 0.4,
                        ),
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    // Filler
                    Container(
                      height: AppDimensions.progressBarHeight,
                      width: width * progress,
                      decoration: BoxDecoration(
                        gradient: AppGradients.primary,
                        borderRadius: BorderRadius.circular(999),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryContainer.withValues(
                              alpha: 0.4,
                            ),
                            blurRadius: 12,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        );
      },
    );
  }
}

/// Skill row with name, animated percentage label and bar.
class SkillRow extends StatelessWidget {
  final String name;
  final double value;
  final bool showPercent;

  const SkillRow({
    super.key,
    required this.name,
    required this.value,
    this.showPercent = true,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              name,
              style: textTheme.titleMedium?.copyWith(
                color: AppColors.onSurface,
              ),
            ),
            if (showPercent)
              Text(
                    '${value.round()}%',
                    style: textTheme.titleMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  )
                  .animate(onPlay: (c) => c.repeat())
                  .shimmer(
                    duration: const Duration(milliseconds: 1400),
                    color: AppColors.primaryFixedDim,
                  ),
          ],
        ),
        const SizedBox(height: 10),
        SkillProgressBar(value: value),
        const SizedBox(height: 20),
      ],
    );
  }
}
