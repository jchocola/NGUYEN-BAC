import 'package:flutter/material.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/responsive/responsive.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/tech_glyph_tile.dart';
import '../model/tool_model.dart';

/// "Tools & Technologies" grid.
class ToolsSection extends StatelessWidget {
  final List<ToolModel> tools;

  const ToolsSection({super.key, required this.tools});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDesktop = Responsive.isDesktop(context);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: tools.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isDesktop ? 3 : 2,
        crossAxisSpacing: AppDimensions.spacingMd,
        mainAxisSpacing: AppDimensions.spacingMd,
        childAspectRatio: 2.2,
      ),
      itemBuilder: (context, index) {
        final tool = tools[index];
        return GlassCard(
          padding: const EdgeInsets.all(AppDimensions.spacingMd),
          child: Row(
            children: [
              TechGlyphTile(iconKey: tool.iconKey, size: 40),
              const SizedBox(width: AppDimensions.spacingMd),
              Expanded(
                child: Text(
                  tool.name,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
