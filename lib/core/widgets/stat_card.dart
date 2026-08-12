import 'package:flutter/material.dart';

import '../colors/app_colors.dart';
import 'animated_counter.dart';

/// A highlight statistic: big gradient number + label.
class StatCard extends StatelessWidget {
  final String value; // e.g. "3+"
  final String label;
  final int counterTarget;
  final IconData? icon;

  const StatCard({
    super.key,
    required this.value,
    required this.label,
    this.counterTarget = 0,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final suffix = value.replaceAll(RegExp(r'[0-9.]'), '');

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      decoration: BoxDecoration(
        color: AppColors.glass,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, color: AppColors.primary, size: 22),
            const SizedBox(height: 12),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              AnimatedCounter(
                target: counterTarget > 0 ? counterTarget.toDouble() : 0,
                style: textTheme.headlineLarge?.copyWith(fontSize: 36),
              ),
              if (suffix.isNotEmpty)
                Text(
                  suffix,
                  style: textTheme.headlineLarge?.copyWith(
                    fontSize: 36,
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
