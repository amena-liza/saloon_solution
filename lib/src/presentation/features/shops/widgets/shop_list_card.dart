import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../../core/extensions/currency_formatting.dart';
import '../../../../domain/entities/shop_entity.dart';
import '../../../core/theme/theme.dart';
import 'shop_color_helpers.dart';

class ShopListCard extends StatelessWidget {
  const ShopListCard({
    super.key,
    required this.shop,
    required this.onViewTap,
    this.onCardTap,
  });

  final Shop shop;
  final VoidCallback onViewTap;
  final VoidCallback? onCardTap;

  @override
  Widget build(BuildContext context) {
    final shopColors = context.color.shop;
    final locale = context.locale;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onCardTap ?? onViewTap,
        borderRadius: BorderRadius.circular(context.radius.r12),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: shopColors.cardBackground,
            borderRadius: BorderRadius.circular(context.radius.r12),
            boxShadow: [
              BoxShadow(
                color: shopColors.cardShadow,
                blurRadius: context.spacing.s8,
                offset: Offset(0, context.spacing.s2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(context.radius.r12),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(width: 4, color: shopColors.cardAccent),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(context.spacing.s12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _ShopIcon(),
                          Gap(context.spacing.s12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  shop.name,
                                  style: context.textStyle.bodyMedium.copyWith(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                  ),
                                ),
                                Gap(context.spacing.s4),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.location_on_outlined,
                                      size: 14,
                                      color: context.color.text.secondary,
                                    ),
                                    Gap(context.spacing.s4),
                                    Expanded(
                                      child: Text(
                                        '${shop.area}, ${shop.subArea}',
                                        style: context.textStyle.bodyMedium
                                            .copyWith(
                                          color: context.color.text.secondary,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Gap(context.spacing.s4),
                                Row(
                                  children: [
                                    Container(
                                      width: 8,
                                      height: 8,
                                      decoration: BoxDecoration(
                                        color: shopTagDotColor(
                                          context,
                                          shop.tag,
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    Gap(context.spacing.s6),
                                    Text(
                                      locale.shopTagLabel(shop.tag),
                                      style: context.textStyle.bodyMedium
                                          .copyWith(fontSize: 13),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Gap(context.spacing.s8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              _VisitStatusPill(
                                label: locale.shopVisitStatusLabel(
                                  shop.visitStatus,
                                ),
                                color: shopVisitStatusColor(
                                  context,
                                  shop.visitStatus,
                                ),
                              ),
                              Gap(context.spacing.s8),
                              _ViewButton(onTap: onViewTap),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ShopIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final shopColors = context.color.shop;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: shopColors.shopIconBackground,
        borderRadius: BorderRadius.circular(context.radius.r6),
      ),
      child: Icon(
        Icons.storefront_outlined,
        color: shopColors.shopIconForeground,
        size: 22,
      ),
    );
  }
}

class _VisitStatusPill extends StatelessWidget {
  const _VisitStatusPill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.spacing.s8,
        vertical: context.spacing.s4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(context.radius.r16),
      ),
      child: Text(
        label,
        style: context.textStyle.bodyMedium.copyWith(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _ViewButton extends StatelessWidget {
  const _ViewButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        foregroundColor: context.color.primary,
        side: BorderSide(color: context.color.primary),
        padding: EdgeInsets.symmetric(
          horizontal: context.spacing.s12,
          vertical: context.spacing.s4,
        ),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.radius.r6),
        ),
      ),
      child: Text(
        context.locale.shopViewButton,
        style: context.textStyle.bodyMedium.copyWith(
          color: context.color.primary,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
      ),
    );
  }
}
