import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/colors/app_gradients.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/responsive/responsive.dart';
import '../../../core/utils/app_launcher.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/gradient_text.dart';
import '../../../core/widgets/neon_dot.dart' show NeonDot;
import '../../../core/widgets/section.dart';
import '../../../core/widgets/section_title.dart';
import '../../../core/widgets/social_button.dart';
import '../../contact/model/social_link_model.dart';

/// Contact page hero (screenshot: CONTACT).
class ContactHero extends StatelessWidget {
  const ContactHero({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDesktop = Responsive.isDesktop(context);

    return Section(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.gutter,
        vertical: isDesktop
            ? AppDimensions.spacingXxl
            : AppDimensions.spacingXl,
      ),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          NeonDot(
                            color: Theme.of(context).colorScheme.tertiary,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            AppStrings.contactOverline.tr(),
                            style: textTheme.labelSmall?.copyWith(
                              color: Theme.of(context).colorScheme.tertiary,
                              letterSpacing: 2.4,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppDimensions.spacingLg),
                      Text(
                        AppStrings.contactTitle.tr(),
                        style: textTheme.headlineLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      GradientText(
                        AppStrings.contactTitleGradient.tr(),
                        gradient: AppGradients.textBrand,
                        style: textTheme.displayMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.spacingMd),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 500),
                        child: Text(
                          AppStrings.contactSubtitle.tr(),
                          style: textTheme.bodyLarge,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.spacingXl),
                      GradientButton(
                        label: AppStrings.contactFormSubmit.tr(),
                        icon: Iconsax.send,
                        onPressed: () => context.go('/contact'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppDimensions.spacingXl),
                const Expanded(flex: 5, child: _ContactVisual()),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    NeonDot(color: Theme.of(context).colorScheme.tertiary),
                    const SizedBox(width: 10),
                    Text(
                      AppStrings.contactOverline.tr(),
                      style: textTheme.labelSmall?.copyWith(
                        color: Theme.of(context).colorScheme.tertiary,
                        letterSpacing: 2.4,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.spacingLg),
                Text(
                  AppStrings.contactTitle.tr(),
                  style: textTheme.headlineLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                GradientText(
                  AppStrings.contactTitleGradient.tr(),
                  gradient: AppGradients.textBrand,
                  style: textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingMd),
                Text(
                  AppStrings.contactSubtitle.tr(),
                  style: textTheme.bodyLarge,
                ),
                const SizedBox(height: AppDimensions.spacingXl),
                GradientButton(
                  label: AppStrings.contactFormSubmit.tr(),
                  icon: Iconsax.send,
                  onPressed: () => context.go('/contact'),
                ),
              ],
            ),
    );
  }
}

class _ContactVisual extends StatelessWidget {
  const _ContactVisual();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 340,
      height: 380,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 280,
            height: 280,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppGradients.glowLime,
            ),
          ),
          Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.tertiaryContainer,
                  AppColors.primaryContainer,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.tertiaryContainer.withValues(alpha: 0.5),
                  blurRadius: 60,
                  spreadRadius: 6,
                ),
              ],
            ),
            child: const Icon(
              Iconsax.mobile,
              size: 92,
              color: AppColors.onPrimaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}

/// Contact information panel + social links.
class ContactInfoPanel extends StatelessWidget {
  final List<SocialLinkModel> socialLinks;

  const ContactInfoPanel({super.key, required this.socialLinks});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final items = [
      (
        Iconsax.sms,
        AppStrings.contactInfoEmail.tr(),
        AppStrings.emailValue.tr(),
      ),
      (
        Iconsax.location,
        AppStrings.contactInfoLocation.tr(),
        AppStrings.locationValue.tr(),
      ),
      (
        Iconsax.call,
        AppStrings.contactInfoPhone.tr(),
        AppStrings.phoneValue.tr(),
      ),
      (Iconsax.clock, AppStrings.contactInfoAvailability.tr(), '●'),
    ];

    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingXl),
      decoration: BoxDecoration(
        gradient: AppGradients.brand,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        boxShadow: [
          BoxShadow(
            color: AppColors.secondaryContainer.withValues(alpha: 0.3),
            blurRadius: 36,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.contactInfoTitle.tr(),
            style: textTheme.headlineMedium?.copyWith(
              color: AppColors.onPrimaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingLg),
          for (final (icon, label, value) in items) ...[
            _InfoRow(icon: icon, label: label, value: value),
            const SizedBox(height: AppDimensions.spacingMd),
          ],
          const Divider(color: Color(0x33FFFFFF)),
          const SizedBox(height: AppDimensions.spacingMd),
          Text(
            AppStrings.contactConnect.tr(),
            style: textTheme.titleMedium?.copyWith(
              color: AppColors.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          Wrap(
            spacing: 12,
            children: [
              for (final link in socialLinks)
                _SocialTile(link: link, icon: _iconFor(link.id)),
            ],
          ),
        ],
      ),
    );
  }

  static IconData _iconFor(String id) => switch (id) {
    'github' => Iconsax.code,
    'linkedin' => Iconsax.profile,
    'telegram' => Iconsax.send_2,
    _ => Iconsax.sms,
  };
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 20, color: Colors.white),
        ),
        const SizedBox(width: AppDimensions.spacingMd),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: textTheme.labelSmall?.copyWith(
                color: Colors.white.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: textTheme.bodyMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SocialTile extends StatelessWidget {
  final SocialLinkModel link;
  final IconData icon;

  const _SocialTile({required this.link, required this.icon});

  @override
  Widget build(BuildContext context) {
    return SocialButton(link: link, icon: icon, size: 44);
  }
}

/// "Let's build" + location + quick chat summary cards (compact).
class ContactExtras extends StatelessWidget {
  const ContactExtras({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Where I'm located
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppDimensions.spacingLg),
          decoration: BoxDecoration(
            color: AppColors.glass,
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.contactLocationTitle.tr(),
                style: textTheme.titleMedium?.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppDimensions.spacingMd),
              Row(
                children: [
                  const Icon(Iconsax.location, color: AppColors.primary),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.contactLocationCity.tr(),
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        AppStrings.contactLocationCountry.tr(),
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.spacingMd),
              TextButton.icon(
                onPressed: () => AppLauncher.openUrl(AppConstants.googleMaps),
                icon: const Icon(Iconsax.map, size: 18),
                label: Text(AppStrings.contactViewMaps.tr()),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppDimensions.spacingLg),
        // Quick chat
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppDimensions.spacingLg),
          decoration: BoxDecoration(
            color: AppColors.glass,
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.contactQuickChat.tr(),
                style: textTheme.titleMedium?.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                AppStrings.contactQuickChatDesc.tr(),
                style: textTheme.bodySmall,
              ),
              const SizedBox(height: AppDimensions.spacingLg),
              _QuickChatButton(
                icon: Iconsax.calendar,
                title: AppStrings.contactScheduleCall.tr(),
                subtitle: AppStrings.contactScheduleCallDesc.tr(),
                gradient: AppGradients.primary,
              ),
              const SizedBox(height: AppDimensions.spacingMd),
              _QuickChatButton(
                icon: Iconsax.send_2,
                title: AppStrings.contactChatTelegram.tr(),
                subtitle: AppStrings.contactChatTelegramDesc.tr(),
                gradient: AppGradients.brand,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _QuickChatButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final LinearGradient gradient;

  const _QuickChatButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.spacingMd),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: AppColors.onPrimaryContainer),
          ),
          const SizedBox(width: AppDimensions.spacingMd),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: textTheme.titleSmall?.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(subtitle, style: textTheme.bodySmall),
            ],
          ),
          const Spacer(),
          const Icon(Iconsax.arrow_right, size: 18, color: AppColors.primary),
        ],
      ),
    );
  }
}
