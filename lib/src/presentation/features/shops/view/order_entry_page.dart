import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../../core/extensions/currency_formatting.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../controllers/order_entry_controller.dart';
import '../widgets/shop_app_bar.dart';
import '../widgets/product_grid_card.dart';

class OrderEntryPage extends GetView<OrderEntryController> {
  const OrderEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.color.scaffoldBackground,
        elevation: 0,
        leading: const ShopAppBarBackButton(),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.locale.shopOrderTitle,
              style: context.textStyle.headingSmall.copyWith(
                fontSize: 16,
                color: context.color.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              controller.shopSubtitle,
              style: context.textStyle.bodyMedium.copyWith(
                color: context.color.text.secondary,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: LoadingIndicator());
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(context.spacing.s16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: controller.onSearchChanged,
                      decoration: InputDecoration(
                        hintText: context.locale.shopOrderSearchPlaceholder,
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(context.radius.r12),
                        ),
                      ),
                    ),
                  ),
                  Gap(context.spacing.s8),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.all(context.spacing.s12),
                      minimumSize: const Size(48, 48),
                    ),
                    child: const Icon(Icons.filter_list),
                  ),
                ],
              ),
            ),
            _CategoryChips(controller: controller),
            Gap(context.spacing.s12),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.spacing.s16),
              child: Text(
                context.locale.shopOrderAiSection,
                style: context.textStyle.bodyMedium.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Gap(context.spacing.s8),
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.fromLTRB(
                  context.spacing.s16,
                  0,
                  context.spacing.s16,
                  context.spacing.s16,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 0.58,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: controller.products.length,
                itemBuilder: (context, index) {
                  final product = controller.products[index];
                  return ProductGridCard(
                    controller: controller,
                    sku: product.sku,
                    name: product.name,
                    price: product.price,
                  );
                },
              ),
            ),
            Obx(() {
              if (!controller.hasCartItems) return const SizedBox.shrink();
              return _OrderReviewButton(controller: controller);
            }),
          ],
        );
      }),
    );
  }
}

class _OrderReviewButton extends StatelessWidget {
  const _OrderReviewButton({required this.controller});

  final OrderEntryController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        context.spacing.s16,
        context.spacing.s8,
        context.spacing.s16,
        context.spacing.s16,
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () => context.pushNamed(
              Routes.cartSummary,
              pathParameters: {'shopId': controller.shopId},
              queryParameters: {'name': controller.shopName},
            ),
            style: FilledButton.styleFrom(
              backgroundColor: context.color.primary,
              padding: EdgeInsets.symmetric(vertical: context.spacing.s12),
            ),
            child: Text(
              context.locale.shopOrderReview,
              style: context.textStyle.bodyMedium.copyWith(
                color: context.color.onPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryChips extends StatelessWidget {
  const _CategoryChips({required this.controller});

  final OrderEntryController controller;

  @override
  Widget build(BuildContext context) {
    final shopColors = context.color.shop;
    return Obx(() {
      final selected = controller.selectedCategoryId.value;
      return SizedBox(
        height: 36,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: context.spacing.s16),
          itemCount: controller.categories.length,
          separatorBuilder: (_, __) => Gap(context.spacing.s8),
          itemBuilder: (context, index) {
            final category = controller.categories[index];
            final isSelected = selected == category.id;
            return FilterChip(
              label: Text(
                context.locale.productCategoryLabel(category.labelKey),
              ),
              selected: isSelected,
              showCheckmark: false,
              onSelected: (_) => controller.onCategorySelected(category.id),
              backgroundColor: shopColors.filterChipUnselected,
              selectedColor: shopColors.filterChipSelected,
              labelStyle: context.textStyle.bodyMedium.copyWith(
                color: isSelected
                    ? context.color.onPrimary
                    : shopColors.filterChipUnselectedText,
                fontSize: 12,
              ),
              side: BorderSide(
                color: isSelected
                    ? shopColors.filterChipSelected
                    : context.color.border,
              ),
            );
          },
        ),
      );
    });
  }
}
