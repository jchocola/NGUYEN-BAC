import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/glass_card.dart';
import '../controller/contact_controller.dart';

/// "Send Me a Message" form (RULE.md §41).
class ContactForm extends StatelessWidget {
  final ContactController controller;

  const ContactForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GlassCard(
      padding: const EdgeInsets.all(AppDimensions.spacingXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.contactFormTitle.tr(),
            style: textTheme.headlineMedium?.copyWith(
              color: AppColors.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingXl),
          _NameEmailRow(controller: controller),
          const SizedBox(height: AppDimensions.spacingMd),
          TextField(
            controller: controller.subjectController,
            decoration: InputDecoration(
              labelText: AppStrings.contactFormSubject.tr(),
              hintText: AppStrings.contactFormSubject.tr(),
              prefixIcon: const Icon(Iconsax.direct, size: 20),
              errorText: controller.subjectError,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          TextField(
            controller: controller.messageController,
            maxLines: 5,
            decoration: InputDecoration(
              labelText: AppStrings.contactFormMessage.tr(),
              hintText: AppStrings.contactFormMessage.tr(),
              alignLabelWithHint: true,
              prefixIcon: const Padding(
                padding: EdgeInsets.only(bottom: 80),
                child: Icon(Iconsax.document, size: 20),
              ),
              errorText: controller.messageError,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingLg),
          if (controller.sent) ...[
            Container(
              padding: const EdgeInsets.all(AppDimensions.spacingMd),
              decoration: BoxDecoration(
                color: AppColors.tertiaryContainer.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.tertiary),
              ),
              child: Row(
                children: [
                  const Icon(
                    Iconsax.check,
                    size: 20,
                    color: AppColors.tertiary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      AppStrings.contactFormSuccess.tr(),
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.tertiary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.spacingLg),
          ],
          GradientButton(
            label: controller.sending
                ? AppStrings.contactFormSending.tr()
                : AppStrings.contactFormSubmit.tr(),
            icon: Iconsax.send,
            expand: true,
            loading: controller.sending,
            onPressed: controller.sending ? null : controller.submit,
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Iconsax.lock, size: 14, color: AppColors.outline),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  AppStrings.contactFormSecure.tr(),
                  textAlign: TextAlign.center,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.outline,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NameEmailRow extends StatelessWidget {
  final ContactController controller;

  const _NameEmailRow({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: TextField(
            controller: controller.nameController,
            decoration: InputDecoration(
              labelText: AppStrings.contactFormName.tr(),
              hintText: AppStrings.contactFormName.tr(),
              prefixIcon: const Icon(Iconsax.user, size: 20),
              errorText: controller.nameError,
            ),
          ),
        ),
        const SizedBox(width: AppDimensions.spacingMd),
        Expanded(
          child: TextField(
            controller: controller.emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              labelText: AppStrings.contactFormEmail.tr(),
              hintText: AppStrings.contactFormEmail.tr(),
              prefixIcon: const Icon(Iconsax.sms, size: 20),
              errorText: controller.emailError,
            ),
          ),
        ),
      ],
    );
  }
}
