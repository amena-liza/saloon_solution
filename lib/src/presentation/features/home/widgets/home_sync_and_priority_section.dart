import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../../core/extensions/currency_formatting.dart';
import '../../../../domain/entities/home_entity.dart';
import '../../../core/theme/theme.dart';

class HomeOfflineSyncCard extends StatelessWidget {
  const HomeOfflineSyncCard({
    super.key,
    required this.pendingCount,
    required this.isSyncing,
    required this.onSync,
  });

  final int pendingCount;
  final bool isSyncing;
  final VoidCallback onSync;

  @override
  Widget build(BuildContext context) {
    final homeColors = context.color.home;
    final locale = context.locale;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.s16),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: homeColors.cardBackground,
          borderRadius: BorderRadius.circular(context.radius.r12),
          border: Border.all(color: homeColors.offlineSyncBorder),
        ),
        child: Padding(
          padding: EdgeInsets.all(context.spacing.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                locale.homeOfflineSync,
                style: context.textStyle.bodyMedium.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: homeColors.offlineSyncHeader,
                ),
              ),
              Gap(context.spacing.s4),
              Text(
                locale.homeOfflineSyncPending(context.formatCount(pendingCount)),
                style: context.textStyle.bodyMedium.copyWith(
                  fontSize: 12,
                  color: context.color.text.secondary,
                ),
              ),
              Gap(context.spacing.s12),
              Material(
                color: homeColors.syncButtonBackground,
                borderRadius: BorderRadius.circular(context.radius.r16),
                child: InkWell(
                  onTap: isSyncing ? null : onSync,
                  borderRadius: BorderRadius.circular(context.radius.r16),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.spacing.s16,
                      vertical: context.spacing.s8,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (isSyncing)
                          SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: homeColors.syncButtonText,
                            ),
                          )
                        else
                          Icon(
                            Icons.sync,
                            size: 16,
                            color: homeColors.syncButtonText,
                          ),
                        Gap(context.spacing.s8),
                        Text(
                          locale.homeSyncNow,
                          style: context.textStyle.bodyMedium.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                            color: homeColors.syncButtonText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomePriorityShopsSection extends StatelessWidget {
  const HomePriorityShopsSection({
    super.key,
    required this.shops,
    required this.onVisitShop,
    required this.onShopView,
  });

  final List<PriorityShop> shops;
  final VoidCallback onVisitShop;
  final ValueChanged<PriorityShop> onShopView;

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;
    final homeColors = context.color.home;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: context.spacing.s16),
          child: Text(
            locale.homePriorityShops,
            style: context.textStyle.bodyMedium.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 15,
            ),
          ),
        ),
        Gap(context.spacing.s12),
        SizedBox(
          height: 160,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: context.spacing.s16),
            itemCount: shops.length,
            separatorBuilder: (_, __) => Gap(context.spacing.s12),
            itemBuilder: (context, index) {
              final shop = shops[index];
              return SizedBox(
                width: 200,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: homeColors.cardBackground,
                    borderRadius: BorderRadius.circular(context.radius.r12),
                    border: Border.all(color: homeColors.cardBorder),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(context.spacing.s12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          shop.name,
                          style: context.textStyle.bodyMedium.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Gap(context.spacing.s4),
                        Text(
                          locale.homePriorityShopDue(
                            context.formatCurrencyCompact(shop.dueAmount),
                          ),
                          style: context.textStyle.bodyMedium.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: homeColors.priorityShopDue,
                          ),
                        ),
                        Gap(context.spacing.s8),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: 14,
                              color: context.color.primary,
                            ),
                            Gap(context.spacing.s4),
                            Expanded(
                              child: Text(
                                shop.address,
                                style: context.textStyle.bodyMedium.copyWith(
                                  fontSize: 10,
                                  color: context.color.text.secondary,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Align(
                          alignment: Alignment.centerRight,
                          child: OutlinedButton(
                            onPressed: () => onShopView(shop),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: context.color.primary,
                              side: BorderSide(color: context.color.primary),
                              padding: EdgeInsets.symmetric(
                                horizontal: context.spacing.s16,
                                vertical: context.spacing.s4,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              locale.shopViewButton,
                              style: context.textStyle.bodyMedium.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        Gap(context.spacing.s16),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: context.spacing.s16),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onVisitShop,
              style: FilledButton.styleFrom(
                backgroundColor: context.color.primary,
                foregroundColor: context.color.onPrimary,
                padding: EdgeInsets.symmetric(vertical: context.spacing.s12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(context.radius.r12),
                ),
              ),
              child: Text(
                locale.homeVisitShop,
                style: context.textStyle.bodyMedium.copyWith(
                  fontWeight: FontWeight.w700,
                  color: context.color.onPrimary,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
