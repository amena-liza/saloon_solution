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
import '../controllers/shop_list_controller.dart';
import '../widgets/shop_app_bar.dart';
import '../widgets/shop_list_card.dart';

class ShopsPage extends GetView<ShopListController> {
  const ShopsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      appBar: _ShopsAppBar(),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: LoadingIndicator());
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                context.spacing.s16,
                context.spacing.s12,
                context.spacing.s16,
                0,
              ),
              child: _SearchField(
                onChanged: controller.onSearchChanged,
              ),
            ),
            Gap(context.spacing.s12),
            _FilterChips(controller: controller),
            Gap(context.spacing.s12),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.spacing.s16),
              child: Text(
                context.locale.shopListHeader(
                  context.formatCount(controller.displayedCount),
                ),
                style: context.textStyle.bodyMedium.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ),
            Gap(context.spacing.s8),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.fromLTRB(
                  context.spacing.s16,
                  0,
                  context.spacing.s16,
                  context.spacing.s16,
                ),
                itemCount: controller.shops.length,
                separatorBuilder: (_, __) => Gap(context.spacing.s12),
                itemBuilder: (context, index) {
                  final shop = controller.shops[index];
                  void openDetail() => context.pushNamed(
                    Routes.shopDetail,
                    pathParameters: {'shopId': shop.id},
                  );
                  return ShopListCard(
                    shop: shop,
                    onCardTap: openDetail,
                    onViewTap: openDetail,
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _ShopsAppBar extends StatelessWidget implements PreferredSizeWidget {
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
        context.locale.shopListTitle,
        style: context.textStyle.headingSmall.copyWith(
          color: context.color.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
      actions: [
        ShopAddPillButton(
          label: context.locale.shopAddButton,
          onTap: () => context.pushNamed(Routes.addShop),
        ),
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: context.locale.shopSearchPlaceholder,
        prefixIcon: Icon(Icons.search, color: context.color.icon),
        filled: true,
        fillColor: context.color.inputBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(context.radius.r12),
          borderSide: BorderSide(color: context.color.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(context.radius.r12),
          borderSide: BorderSide(color: context.color.border),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: context.spacing.s12,
          vertical: context.spacing.s12,
        ),
      ),
    );
  }
}

class _FilterChips extends StatelessWidget {
  const _FilterChips({required this.controller});

  final ShopListController controller;

  @override
  Widget build(BuildContext context) {
    final counts = controller.filterCounts.value;
    if (counts == null) return const SizedBox.shrink();

    final filters = [
      (ShopListFilter.all, context.locale.shopFilterAll(
        context.formatCount(counts.all),
      )),
      (ShopListFilter.hasDue, context.locale.shopFilterDue(
        context.formatCount(counts.hasDue),
      )),
      (ShopListFilter.newOrder, context.locale.shopFilterNewOrder(
        context.formatCount(counts.newOrder),
      )),
      // TODO: confirm label — screenshot chip was cut off; using ভিজিট বাকি
      (ShopListFilter.pendingVisit, context.locale.shopFilterPendingVisit(
        context.formatCount(counts.pendingVisit),
      )),
    ];

    return Obx(() {
      final selected = controller.selectedFilter.value;
      final shopColors = context.color.shop;
      return SizedBox(
        height: 36,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: context.spacing.s16),
          itemCount: filters.length,
          separatorBuilder: (_, __) => Gap(context.spacing.s8),
          itemBuilder: (context, index) {
            final filter = filters[index];
            final isSelected = selected == filter.$1;
            return FilterChip(
              label: Text(filter.$2),
              selected: isSelected,
              showCheckmark: false,
              onSelected: (_) => controller.onFilterSelected(filter.$1),
              backgroundColor: shopColors.filterChipUnselected,
              selectedColor: shopColors.filterChipSelected,
              labelStyle: context.textStyle.bodyMedium.copyWith(
                color: isSelected
                    ? context.color.onPrimary
                    : shopColors.filterChipUnselectedText,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              side: BorderSide(
                color: isSelected
                    ? shopColors.filterChipSelected
                    : context.color.border,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(context.radius.r16),
              ),
            );
          },
        ),
      );
    });
  }
}
