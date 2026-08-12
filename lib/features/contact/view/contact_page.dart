import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/responsive/responsive.dart';
import '../../../core/widgets/page_shell.dart';
import '../../../core/widgets/section.dart';
import '../controller/contact_controller.dart';
import '../repository/social_links_repository.dart';
import '../widgets/contact_form.dart';
import '../widgets/contact_widgets.dart';

/// Contact page (screenshot: CONTACT).
class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  late final ContactController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ContactController(SocialLinksRepositoryImpl());
    _controller.load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return PageShell(
      child: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          return Column(
            children: [
              const ContactHero(),
              Section(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.gutter,
                  vertical: AppDimensions.spacingXl,
                ),
                child: isDesktop
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 5,
                            child: ContactInfoPanel(
                              socialLinks: _controller.socialLinks,
                            ),
                          ),
                          const SizedBox(width: AppDimensions.spacingLg),
                          Expanded(
                            flex: 6,
                            child: ContactForm(controller: _controller),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          ContactInfoPanel(
                            socialLinks: _controller.socialLinks,
                          ),
                          const SizedBox(height: AppDimensions.spacingLg),
                          ContactForm(controller: _controller),
                        ],
                      ),
              ),
              Section(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.gutter,
                  vertical: AppDimensions.spacingXl,
                ),
                child: isDesktop
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: _BuildSection()),
                          const SizedBox(width: AppDimensions.spacingLg),
                          Expanded(child: ContactExtras()),
                        ],
                      )
                    : Column(
                        children: [
                          _BuildSection(),
                          const SizedBox(height: AppDimensions.spacingLg),
                          ContactExtras(),
                        ],
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// "Let's build something amazing" services list.
class _BuildSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final items = [
      (Iconsax.mobile, AppStrings.contactBuildApp),
      (Iconsax.monitor, AppStrings.contactBuildWeb),
      (Iconsax.pen_tool, AppStrings.contactBuildUi),
      (Iconsax.code_1, AppStrings.contactBuildOpenSource),
    ];

    return Container(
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
            AppStrings.contactBuildTitle.tr(),
            style: textTheme.headlineMedium?.copyWith(
              color: AppColors.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingSm),
          Text(
            AppStrings.contactBuildSubtitle.tr(),
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: AppDimensions.spacingXl),
          for (final (icon, key) in items) ...[
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        AppColors.primaryContainer,
                        AppColors.secondaryContainer,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    size: 20,
                    color: AppColors.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacingMd),
                Expanded(
                  child: Text(
                    key.tr(),
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacingLg),
          ],
        ],
      ),
    );
  }
}
