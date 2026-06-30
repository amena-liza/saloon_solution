import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../../core/extensions/currency_formatting.dart';
import '../../../../domain/entities/shop_entity.dart';
import '../../../core/theme/theme.dart';
import 'shop_color_helpers.dart';

class ShopStatGrid extends StatelessWidget {
  const ShopStatGrid({super.key, required this.shop});

  final Shop shop;

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final stats = [
      (
        locale.shopStatTotalDue,
        context.formatCurrency(shop.dueAmount),
        locale.shopStatInvoiceCount(context.formatCount(shop.invoiceCount)),
      ),
      (
        locale.shopStatLastOrder,
        context.formatDays(shop.lastOrderDays),
        shop.lastOrderDate,
      ),
      (
        locale.shopStatMonthlyAvg,
        context.formatCurrencyCompact(shop.monthlyAverage),
        locale.shopStatLastSixMonths,
      ),
      (
        locale.shopStatPaymentSpeed,
        context.formatDays(shop.paymentSpeedDays),
        locale.shopStatAvgPayment,
      ),
      (
        locale.shopStatOpeningBalance,
        context.formatCurrency(shop.openingBalance, includeSuffix: false),
        '',
      ),
      (
        locale.shopStatClosingBalance,
        context.formatCurrency(shop.closingBalance, includeSuffix: false),
        '',
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.92,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: stats.length,
      itemBuilder: (context, index) {
        final stat = stats[index];
        return _StatCard(
          label: stat.$1,
          value: stat.$2,
          caption: stat.$3,
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.caption,
  });

  final String label;
  final String value;
  final String caption;

  @override
  Widget build(BuildContext context) {
    final shopColors = context.color.shop;
    return Container(
      padding: EdgeInsets.all(context.spacing.s8),
      decoration: BoxDecoration(
        color: shopColors.statCardBackground,
        borderRadius: BorderRadius.circular(context.radius.r6),
        border: Border.all(color: shopColors.statCardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: context.textStyle.bodyMedium.copyWith(
              fontSize: 10,
              color: context.color.text.secondary,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Gap(context.spacing.s4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: context.textStyle.bodyMedium.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ),
          if (caption.isNotEmpty) ...[
            Gap(context.spacing.s4),
            Text(
              caption,
              style: context.textStyle.bodyMedium.copyWith(
                color: context.color.text.secondary,
                fontSize: 10,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );
  }
}

class ShopTagChipsRow extends StatelessWidget {
  const ShopTagChipsRow({super.key, required this.tags});

  final List<ShopTag> tags;

  @override
  Widget build(BuildContext context) {
    final shopColors = context.color.shop;
    return Wrap(
      spacing: context.spacing.s8,
      runSpacing: context.spacing.s8,
      children: tags.map((tag) {
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: context.spacing.s8,
            vertical: context.spacing.s6,
          ),
          decoration: BoxDecoration(
            color: shopColors.tagChipBackground,
            borderRadius: BorderRadius.circular(context.radius.r16),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: shopTagDotColor(context, tag),
                  shape: BoxShape.circle,
                ),
              ),
              Gap(context.spacing.s6),
              Text(
                context.locale.shopTagLabel(tag),
                style: context.textStyle.bodyMedium.copyWith(fontSize: 12),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
