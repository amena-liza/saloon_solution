import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/constants/app_images.dart';
import '../../../../core/extensions/app_localization.dart';
import '../../../../domain/entities/home_entity.dart';
import '../../../core/theme/theme.dart';

class HomeHeroBanner extends StatelessWidget {
  const HomeHeroBanner({super.key, required this.profile});

  final SrProfile profile;

  @override
  Widget build(BuildContext context) {
    final homeColors = context.color.home;
    final locale = context.locale;

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            homeColors.heroGradientStart,
            homeColors.heroGradientEnd,
          ],
        ),
        image: const DecorationImage(
          image: AssetImage(AppImages.homeHeroBackground),
          fit: BoxFit.fitWidth,
          alignment: Alignment.topCenter,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          context.spacing.s16,
          context.spacing.s8,
          context.spacing.s16,
          context.spacing.s20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              locale.homeGreetingWelcome,
              style: context.textStyle.bodyMedium.copyWith(
                fontSize: 15,
                color: context.color.text.primary,
              ),
            ),
            Gap(context.spacing.s4),
            Text(
              profile.displayName,
              style: context.textStyle.headingLarge.copyWith(
                color: context.color.primary,
                fontWeight: FontWeight.w700,
                fontSize: 22,
              ),
            ),
            Gap(context.spacing.s8),
            Text(
              locale.homeSrIdValue(profile.srId),
              style: context.textStyle.bodyMedium.copyWith(
                fontSize: 12,
                color: context.color.text.secondary,
              ),
            ),
            Gap(context.spacing.s2),
            Text(
              locale.homeAreaValue(profile.area),
              style: context.textStyle.bodyMedium.copyWith(
                fontSize: 12,
                color: context.color.text.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
