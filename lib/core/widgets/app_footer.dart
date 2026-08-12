import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

import '../colors/app_colors.dart';
import '../colors/app_gradients.dart';
import '../constants/app_constants.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_strings.dart';
import '../responsive/responsive.dart';
import 'app_button.dart';
import 'section.dart';

/// Page footer with links and copyright (RULE.md §24).
class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    final links = [
      ('/', AppStrings.navHome),
      ('/about', AppStrings.navAbout),
      ('/projects', AppStrings.navProjects),
      ('/skills', AppStrings.navSkills),
      ('/contact', AppStrings.navContact),
    ];

    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.4)),
        ),
      ),
      child: Section(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.gutter,
          vertical: AppDimensions.spacingXl,
        ),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  AppConstants.brandName,
                  style: textTheme.titleMedium?.copyWith(
                    color: scheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (isDesktop) ...[
                  const Spacer(),
                  for (final (route, key) in links) ...[
                    InkWell(
                      onTap: () => context.go(route),
                      borderRadius: BorderRadius.circular(6),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        child: Text(
                          key.tr(),
                          style: textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ],
            ),
            const SizedBox(height: AppDimensions.spacingLg),
            Divider(color: scheme.outlineVariant),
            const SizedBox(height: AppDimensions.spacingMd),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    '© ${DateTime.now().year} ${AppStrings.footerRights.tr()}',
                    style: textTheme.bodySmall?.copyWith(color: scheme.outline),
                  ),
                ),
                IconButton(
                  onPressed: () => context.go('/contact'),
                  tooltip: 'Contact',
                  icon: Icon(Iconsax.arrow_up, size: 18, color: scheme.primary),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Bottom call-to-action banner (gradient) used above the footer.
class ContactCta extends StatelessWidget {
  const ContactCta({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDesktop = Responsive.isDesktop(context);

    return Section(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.gutter,
        vertical: AppDimensions.spacingXxl,
      ),
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.spacingXl),
        decoration: BoxDecoration(
          gradient: AppGradients.brand,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
          boxShadow: [
            BoxShadow(
              color: AppColors.secondaryContainer.withValues(alpha: 0.3),
              blurRadius: 40,
              offset: const Offset(0, 20),
            ),
          ],
        ),
        child: isDesktop
            ? Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.ctaIdeaTitle.tr(),
                          style: textTheme.headlineLarge?.copyWith(
                            color: AppColors.onPrimaryContainer,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppStrings.ctaIdeaSubtitle.tr(),
                          style: textTheme.bodyLarge?.copyWith(
                            color: AppColors.onPrimaryContainer.withValues(
                              alpha: 0.85,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppDimensions.spacingXl),
                  GradientButton(
                    label: AppStrings.ctaButton.tr(),
                    icon: Iconsax.send,
                    onPressed: () => context.go('/contact'),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    AppStrings.ctaIdeaTitle.tr(),
                    textAlign: TextAlign.center,
                    style: textTheme.headlineMedium?.copyWith(
                      color: AppColors.onPrimaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppStrings.ctaIdeaSubtitle.tr(),
                    textAlign: TextAlign.center,
                    style: textTheme.bodyLarge?.copyWith(
                      color: AppColors.onPrimaryContainer.withValues(
                        alpha: 0.85,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.spacingLg),
                  Center(
                    child: GradientButton(
                      label: AppStrings.ctaButton.tr(),
                      icon: Iconsax.send,
                      onPressed: () => context.go('/contact'),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
