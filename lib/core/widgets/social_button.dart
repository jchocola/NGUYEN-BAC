import 'package:flutter/material.dart';

import '../../features/contact/model/social_link_model.dart';
import '../colors/app_colors.dart';
import '../utils/app_launcher.dart';

/// Circular social button with glow hover (DESIGN.md interactive elements).
class SocialButton extends StatefulWidget {
  final SocialLinkModel link;
  final IconData icon;
  final double size;

  const SocialButton({
    super.key,
    required this.link,
    required this.icon,
    this.size = 44,
  });

  @override
  State<SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<SocialButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: Semantics(
        button: true,
        label: widget.link.label,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _hovered
                ? AppColors.primary.withValues(alpha: 0.15)
                : AppColors.surfaceContainerLow,
            border: Border.all(
              color: _hovered ? AppColors.primary : AppColors.border,
            ),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.3),
                      blurRadius: 20,
                    ),
                  ]
                : null,
          ),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () => AppLauncher.openUrl(widget.link.url),
            child: Icon(
              widget.icon,
              size: widget.size * 0.44,
              color: _hovered ? AppColors.primary : AppColors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
