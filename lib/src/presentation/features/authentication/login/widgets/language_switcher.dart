import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../../core/extensions/app_localization.dart';
import '../../../../../core/gen/l10n/app_localizations.dart';
import '../../../../core/application_state/localization_controller/localization_controller.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/text/typography.dart';

class LanguageSwitcherWidget extends StatelessWidget {
  const LanguageSwitcherWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LocalizationController>();

    return Obx(
      () => PopupMenuButton<Locale>(
        icon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.language, color: context.color.primary),
            Gap(context.spacing.s4),
            BodyMediumText(
              context.locale.getLanguageName(
                controller.locale.languageCode,
              ),
            ),
            const Icon(Icons.arrow_drop_down),
          ],
        ),
        onSelected: controller.changeLocale,
        itemBuilder: (BuildContext context) {
          return AppLocalizations.supportedLocales.map((Locale locale) {
            return PopupMenuItem<Locale>(
              value: locale,
              child: Row(
                children: [
                  Text(context.locale.getLanguageName(locale.languageCode)),
                  if (locale == controller.locale) ...[
                    const Spacer(),
                    Icon(
                      Icons.check,
                      color: Theme.of(context).colorScheme.primary,
                      size: context.spacing.s16,
                    ),
                  ],
                ],
              ),
            );
          }).toList();
        },
      ),
    );
  }
}
