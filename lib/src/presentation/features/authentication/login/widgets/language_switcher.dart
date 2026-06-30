import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../../core/extensions/app_localization.dart';
import '../../../../core/application_state/localization_controller/localization_controller.dart';
import '../../../../core/theme/theme.dart';

class LanguageSwitcherWidget extends StatelessWidget {
  const LanguageSwitcherWidget({super.key});

  static const _banglaLocale = Locale('bn');
  static const _englishLocale = Locale('en');

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LocalizationController>();
    final toggleColors = context.color.languageToggle;

    return Obx(() {
      final isBangla = controller.locale.languageCode == 'bn';

      return DecoratedBox(
        decoration: BoxDecoration(
          color: toggleColors.trackBackground,
          borderRadius: BorderRadius.circular(context.radius.r16),
        ),
        child: Padding(
          padding: EdgeInsets.all(context.spacing.s4),
          child: Row(
            children: [
              Expanded(
                child: _LanguageSegment(
                  label: context.locale.bangla,
                  icon: Icons.translate,
                  isSelected: isBangla,
                  onTap: () => controller.changeLocale(_banglaLocale),
                ),
              ),
              Expanded(
                child: _LanguageSegment(
                  label: context.locale.eng,
                  isSelected: !isBangla,
                  onTap: () => controller.changeLocale(_englishLocale),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}

class _LanguageSegment extends StatelessWidget {
  const _LanguageSegment({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final IconData? icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final toggleColors = context.color.languageToggle;
    final textColor = isSelected
        ? toggleColors.selectedText
        : toggleColors.unselectedText;

    return Material(
      color: isSelected
          ? toggleColors.selectedBackground
          : toggleColors.trackBackground,
      borderRadius: BorderRadius.circular(context.radius.r12),
      elevation: isSelected ? 1 : 0,
      shadowColor: toggleColors.selectedText.withValues(alpha: 0.12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(context.radius.r12),
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: context.spacing.s12,
            horizontal: context.spacing.s8,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: context.spacing.s16, color: textColor),
                Gap(context.spacing.s4),
              ],
              Text(
                label,
                style: context.textStyle.bodyMedium.copyWith(
                  color: textColor,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
