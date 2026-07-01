import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme.dart';

class HomeQuickFindSection extends StatelessWidget {
  const HomeQuickFindSection({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final homeColors = context.color.home;

    final items = [
      (Icons.storefront_outlined, locale.homeQuickFindShops, Routes.shops),
      (Icons.shopping_cart_outlined, locale.homeQuickFindNewOrder, Routes.shops),
      (Icons.account_balance_wallet_outlined, locale.homeQuickFindCollectMoney, Routes.cash),
      (Icons.map_outlined, locale.homeQuickFindRouteMap, Routes.report),
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            locale.homeQuickFind,
            style: context.textStyle.bodyMedium.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 15,
            ),
          ),
          Gap(context.spacing.s12),
          Row(
            children: items.map((item) {
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: item == items.last ? 0 : context.spacing.s8,
                  ),
                  child: _QuickFindTile(
                    icon: item.$1,
                    label: item.$2,
                    backgroundColor: homeColors.quickFindBackground,
                    onTap: () => context.goNamed(item.$3),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _QuickFindTile extends StatelessWidget {
  const _QuickFindTile({
    required this.icon,
    required this.label,
    required this.backgroundColor,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color backgroundColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final homeColors = context.color.home;

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(context.radius.r12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(context.radius.r12),
        child: Container(
          height: 88,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(context.radius.r12),
            border: Border.all(color: homeColors.cardBorder),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: context.color.primary, size: 24),
              Gap(context.spacing.s8),
              Text(
                label,
                style: context.textStyle.bodyMedium.copyWith(fontSize: 10),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
