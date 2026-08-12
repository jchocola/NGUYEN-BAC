import 'package:flutter/material.dart';

import '../constants/app_dimensions.dart';

/// Responsive container with centered max-width + horizontal gutters.
class Section extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double maxWidth;

  const Section({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.symmetric(
      horizontal: AppDimensions.gutter,
      vertical: AppDimensions.spacingXxl,
    ),
    this.maxWidth = AppDimensions.containerMaxWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppDimensions.containerMaxWidth,
        ),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Vertical breathing room between page sections (section-gap).
class SectionGap extends StatelessWidget {
  final double size;

  const SectionGap({super.key, this.size = AppDimensions.sectionGap});

  @override
  Widget build(BuildContext context) => SizedBox(height: size);
}
