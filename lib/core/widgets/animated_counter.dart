import 'package:flutter/material.dart';

/// Counts up to a target value when first built (used for stats).
class AnimatedCounter extends StatefulWidget {
  final double target;
  final int decimals;
  final Duration duration;
  final Curve curve;
  final TextStyle? style;

  const AnimatedCounter({
    super.key,
    required this.target,
    this.decimals = 0,
    this.duration = const Duration(milliseconds: 1200),
    this.curve = Curves.easeOutCubic,
    this.style,
  });

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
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
        final value = widget.target * _animation.value;
        final baseStyle = widget.style ?? DefaultTextStyle.of(context).style;
        return Text(value.toStringAsFixed(widget.decimals), style: baseStyle);
      },
    );
  }
}
