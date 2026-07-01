import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../../core/extensions/currency_formatting.dart';
import '../../../../domain/entities/shop_entity.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../controllers/shop_details_controller.dart';
import '../widgets/shop_app_bar.dart';
import '../widgets/shop_stat_grid.dart';

class ShopDetailPage extends StatefulWidget {
  const ShopDetailPage({super.key, required this.shopId});

  final String shopId;

  @override
  State<ShopDetailPage> createState() => _ShopDetailPageState();
}

class _ShopDetailPageState extends State<ShopDetailPage> {
  late final ShopDetailsController _controller;

  @override
  void initState() {
    super.initState();
    _controller = Get.find<ShopDetailsController>(
      tag: widget.shopId,
    );
    _controller.isCheckingIn.value = false;
  }

  @override
  void activate() {
    super.activate();
    _controller.isCheckingIn.value = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      appBar: _DetailAppBar(controller: _controller),
      body: Obx(() {
        if (_controller.isLoading.value) {
          return const Center(child: LoadingIndicator());
        }
        final shop = _controller.shop.value;
        if (shop == null) {
          return const Center(child: Text('Shop not found'));
        }
        return ListView(
          padding: EdgeInsets.fromLTRB(
            context.spacing.s16,
            context.spacing.s12,
            context.spacing.s16,
            context.spacing.s24,
          ),
          children: [
            _VisitCheckSection(controller: _controller, shop: shop),
            Gap(context.spacing.s16),
            ShopStatGrid(shop: shop),
            Gap(context.spacing.s16),
            ShopTagChipsRow(tags: shop.detailTags),
            Gap(context.spacing.s16),
            Text(
              context.locale.shopRecentOrders,
              style: context.textStyle.bodyMedium.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Gap(context.spacing.s8),
            _RecentOrdersCard(shop: shop),
            Gap(context.spacing.s16),
            _ShopSwitcherCard(controller: _controller, shop: shop),
          ],
        );
      }),
    );
  }
}

class _DetailAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _DetailAppBar({required this.controller});

  final ShopDetailsController controller;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: context.color.scaffoldBackground,
      elevation: 0,
      leading: const ShopAppBarBackButton(),
      centerTitle: true,
      title: Text(
        context.locale.shopDetailTitle,
        style: context.textStyle.headingSmall.copyWith(
          color: context.color.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
      actions: [
        Padding(
          padding: EdgeInsets.only(right: context.spacing.s12),
          child: Material(
            color: context.color.primary,
            borderRadius: BorderRadius.circular(context.radius.r16),
            child: InkWell(
              onTap: controller.onCallShop,
              borderRadius: BorderRadius.circular(context.radius.r16),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: context.spacing.s12,
                  vertical: context.spacing.s6,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.phone, color: context.color.onPrimary, size: 14),
                    Gap(context.spacing.s4),
                    Text(
                      context.locale.shopCallButton,
                      style: TextStyle(
                        color: context.color.onPrimary,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _VisitCheckSection extends StatelessWidget {
  const _VisitCheckSection({
    required this.controller,
    required this.shop,
  });

  final ShopDetailsController controller;
  final Shop shop;

  @override
  Widget build(BuildContext context) {
    final shopColors = context.color.shop;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              context.locale.shopVisitCheck,
              style: context.textStyle.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            if (shop.gpsVerified)
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.spacing.s8,
                  vertical: context.spacing.s4,
                ),
                decoration: BoxDecoration(
                  color: shopColors.gpsBadgeBackground,
                  borderRadius: BorderRadius.circular(context.radius.r12),
                ),
                child: Text(
                  context.locale.shopGpsVerified,
                  style: context.textStyle.bodyMedium.copyWith(
                    color: shopColors.gpsBadgeText,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
        Gap(context.spacing.s8),
        Obx(() {
          return SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: controller.isCheckingIn.value
                  ? null
                  : () => controller.onCheckIn(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: context.color.primary,
                side: BorderSide(color: context.color.primary),
                padding: EdgeInsets.symmetric(vertical: context.spacing.s12),
              ),
              child: controller.isCheckingIn.value
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: context.color.primary,
                      ),
                    )
                  : Text(context.locale.shopCheckIn),
            ),
          );
        }),
      ],
    );
  }
}

class _RecentOrdersCard extends StatelessWidget {
  const _RecentOrdersCard({required this.shop});

  final Shop shop;

  @override
  Widget build(BuildContext context) {
    final shopColors = context.color.shop;
    final orders = shop.recentOrders.take(5).toList();

    return Container(
      decoration: BoxDecoration(
        color: shopColors.cardBackground,
        border: Border.all(color: shopColors.ordersCardBorder),
        borderRadius: BorderRadius.circular(context.radius.r6),
      ),
      child: orders.isEmpty
          ? Padding(
              padding: EdgeInsets.all(context.spacing.s16),
              child: Text(
                '—',
                style: context.textStyle.bodyMedium.copyWith(
                  color: context.color.text.secondary,
                ),
              ),
            )
          : Column(
              children: [
                for (var i = 0; i < orders.length; i++) ...[
                  if (i > 0)
                    Divider(
                      height: 1,
                      thickness: 1,
                      color: shopColors.ordersCardBorder,
                    ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.spacing.s12,
                      vertical: context.spacing.s12,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 56,
                          child: Text(
                            orders[i].date,
                            style: context.textStyle.bodyMedium.copyWith(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            orders[i].itemSummary,
                            style: context.textStyle.bodyMedium.copyWith(
                              fontSize: 12,
                              color: context.color.text.secondary,
                            ),
                          ),
                        ),
                        Gap(context.spacing.s8),
                        Text(
                          context.formatCurrency(orders[i].amount),
                          style: context.textStyle.bodyMedium.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}

class _ShopSwitcherCard extends StatelessWidget {
  const _ShopSwitcherCard({
    required this.controller,
    required this.shop,
  });

  final ShopDetailsController controller;
  final Shop shop;

  @override
  Widget build(BuildContext context) {
    final shopColors = context.color.shop;
    final statusLabel =
        shop.bottomStatusLabel ?? context.locale.shopBottomDueHigh;

    return Obx(() {
      final expanded = controller.isShopSwitcherExpanded.value;
      return Container(
        decoration: BoxDecoration(
          color: shopColors.bottomCardBackground,
          borderRadius: BorderRadius.circular(context.radius.r12),
          boxShadow: [
            BoxShadow(
              color: shopColors.cardShadow,
              blurRadius: context.spacing.s8,
              offset: Offset(0, context.spacing.s2),
            ),
          ],
        ),
        child: Column(
          children: [
            if (expanded)
              Column(
                children: controller.nearbyShops.map((nearby) {
                  return ListTile(
                    title: Text(nearby.name),
                    subtitle: Text('${nearby.area}, ${nearby.subArea}'),
                    onTap: () {
                      context.pushReplacementNamed(
                        Routes.shopDetail,
                        pathParameters: {'shopId': nearby.id},
                      );
                    },
                  );
                }).toList(),
              ),
            InkWell(
              onTap: controller.toggleShopSwitcher,
              borderRadius: BorderRadius.circular(context.radius.r12),
              child: Padding(
                padding: EdgeInsets.all(context.spacing.s16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: shopColors.shopIconBackground,
                      child: Icon(
                        Icons.person,
                        color: shopColors.shopIconForeground,
                        size: 28,
                      ),
                    ),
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
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.spacing.s8,
                              vertical: context.spacing.s2,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFE4EC),
                              borderRadius:
                                  BorderRadius.circular(context.radius.r12),
                            ),
                            child: Text(
                              statusLabel,
                              style: context.textStyle.bodyMedium.copyWith(
                                color: const Color(0xFFE84393),
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      expanded
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      color: context.color.text.secondary,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
