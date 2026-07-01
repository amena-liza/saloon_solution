import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme.dart';
import '../controllers/check_in_controller.dart';
import '../widgets/shop_app_bar.dart';

class CheckInPage extends GetView<CheckInController> {
  const CheckInPage({super.key});

  @override
  Widget build(BuildContext context) {
    final shopColors = context.color.shop;

    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.color.scaffoldBackground,
        elevation: 0,
        leading: const ShopAppBarBackButton(),
        centerTitle: true,
        title: Text(
          context.locale.checkInTitle,
          style: context.textStyle.headingSmall.copyWith(
            color: context.color.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(context.spacing.s16),
        child: Column(
          children: [
            Gap(context.spacing.s24),
            Icon(
              Icons.check_circle,
              color: shopColors.visitStatusGreen,
              size: 72,
            ),
            Gap(context.spacing.s24),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(context.spacing.s20),
              decoration: BoxDecoration(
                color: shopColors.cardBackground,
                borderRadius: BorderRadius.circular(context.radius.r12),
                boxShadow: [
                  BoxShadow(
                    color: shopColors.cardShadow,
                    blurRadius: context.spacing.s12,
                    offset: Offset(0, context.spacing.s4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    context.locale.checkInRecordedHeading,
                    style: context.textStyle.bodyMedium.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Gap(context.spacing.s8),
                  Text(
                    context.locale.checkInRecordedBody,
                    style: context.textStyle.bodyMedium.copyWith(
                      color: context.color.text.secondary,
                      fontSize: 13,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Gap(context.spacing.s16),
                  Row(
                    children: [
                      Expanded(
                        child: _InfoBox(
                          icon: Icons.access_time_outlined,
                          text: controller.formatCheckedInTime(context),
                        ),
                      ),
                      Gap(context.spacing.s8),
                      Expanded(
                        child: _InfoBox(
                          icon: Icons.flag_outlined,
                          text: controller.formatDistance(context),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Gap(context.spacing.s24),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: () => context.pushNamed(Routes.cashCollection),
                    style: FilledButton.styleFrom(
                      backgroundColor: context.color.primary,
                      padding: EdgeInsets.symmetric(
                        vertical: context.spacing.s12,
                      ),
                    ),
                    child: Text(
                      context.locale.checkInTakeCollection,
                      style: const TextStyle(fontSize: 11),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Gap(context.spacing.s8),
                Expanded(
                  child: FilledButton(
                    onPressed: () => context.pushNamed(
                      Routes.orderEntry,
                      pathParameters: {
                        'shopId': controller.checkInResult.shopId,
                      },
                      queryParameters: {
                        'name': controller.shopName,
                        'area': controller.shopArea,
                        'subArea': controller.shopSubArea,
                      },
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFE8E8E8),
                      foregroundColor: context.color.text.primary,
                      padding: EdgeInsets.symmetric(
                        vertical: context.spacing.s12,
                      ),
                    ),
                    child: Text(
                      context.locale.checkInTakeOrder,
                      style: const TextStyle(fontSize: 11),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Gap(context.spacing.s8),
                Expanded(
                  child: FilledButton(
                    onPressed: () => context.pushNamed(
                      Routes.damageDeduction,
                      pathParameters: {
                        'shopId': controller.checkInResult.shopId,
                      },
                      extra: {
                        'shopName': controller.shopName,
                        'dueAmount': controller.dueAmount,
                      },
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFE8E8E8),
                      foregroundColor: context.color.text.primary,
                      padding: EdgeInsets.symmetric(
                        vertical: context.spacing.s12,
                      ),
                    ),
                    child: Text(
                      context.locale.checkInDamageDeduction,
                      style: const TextStyle(fontSize: 11),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
            Gap(context.spacing.s16),
            Text(
              context.locale.checkInOr,
              style: context.textStyle.bodyMedium.copyWith(
                color: context.color.text.secondary,
              ),
            ),
            Gap(context.spacing.s16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  // TODO: confirm — jump to next route shop vs return to list
                  context.go(Routes.shops);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFE8E8E8),
                  foregroundColor: context.color.text.primary,
                  padding: EdgeInsets.symmetric(vertical: context.spacing.s12),
                ),
                child: Text(context.locale.checkInNextShop),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  const _InfoBox({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.spacing.s12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(context.radius.r6),
      ),
      child: Row(
        children: [
          Icon(icon, color: context.color.primary, size: 18),
          Gap(context.spacing.s6),
          Expanded(
            child: Text(
              text,
              style: context.textStyle.bodyMedium.copyWith(fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }
}
