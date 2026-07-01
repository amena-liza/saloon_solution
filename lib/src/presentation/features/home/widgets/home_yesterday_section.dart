import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../../core/extensions/currency_formatting.dart';
import '../../../../core/extensions/date_formatting.dart';
import '../../../../domain/entities/home_entity.dart';
import '../../../core/theme/theme.dart';

class HomeYesterdaySection extends StatelessWidget {
  const HomeYesterdaySection({super.key, required this.stats});

  final YesterdayStats stats;

  @override
  Widget build(BuildContext context) {
    final homeColors = context.color.home;
    final locale = context.locale;

    final statItems = [
      (
        Icons.shopping_cart_outlined,
        locale.homeTotalOrders,
        locale.homeOrderCount(context.formatCount(stats.totalOrders)),
      ),
      (
        Icons.storefront_outlined,
        locale.homeShopVisits,
        context.formatCount(stats.shopVisits),
      ),
      (
        Icons.account_balance_wallet_outlined,
        locale.homeCashCollection,
        context.formatCurrency(stats.cashCollection, includeSuffix: false),
      ),
      (
        Icons.track_changes_outlined,
        locale.homeCashTarget,
        context.formatCurrencyCompactSymbol(stats.cashTarget),
      ),
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.s16),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: homeColors.yesterdaySectionBackground,
          borderRadius: BorderRadius.circular(context.radius.r12),
        ),
        child: Padding(
          padding: EdgeInsets.all(context.spacing.s12),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      locale.homeYesterdayTarget,
                      style: context.textStyle.bodyMedium.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 14,
                    color: context.color.text.secondary,
                  ),
                  Gap(context.spacing.s4),
                  Text(
                    locale.homeTodayDate(
                      context.formatTodayChip(DateTime.now()),
                    ),
                    style: context.textStyle.bodyMedium.copyWith(
                      fontSize: 11,
                      color: context.color.text.secondary,
                    ),
                  ),
                ],
              ),
              Gap(context.spacing.s12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: context.spacing.s8,
                crossAxisSpacing: context.spacing.s8,
                childAspectRatio: 1.6,
                children: statItems.map((item) {
                  return _StatTile(
                    icon: item.$1,
                    label: item.$2,
                    value: item.$3,
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final homeColors = context.color.home;

    return Container(
      padding: EdgeInsets.all(context.spacing.s8),
      decoration: BoxDecoration(
        color: homeColors.statCardBackground,
        borderRadius: BorderRadius.circular(context.radius.r6),
        border: Border.all(color: homeColors.statCardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: context.color.primary),
          Gap(context.spacing.s4),
          Text(
            label,
            style: context.textStyle.bodyMedium.copyWith(
              fontSize: 10,
              color: context.color.text.secondary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Gap(context.spacing.s2),
          Text(
            value,
            style: context.textStyle.bodyMedium.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
