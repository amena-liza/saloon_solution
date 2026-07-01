import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../core/extensions/currency_formatting.dart';
import '../../../core/theme/theme.dart';
import '../controllers/order_entry_controller.dart';

class ProductGridCard extends StatelessWidget {
  const ProductGridCard({
    super.key,
    required this.controller,
    required this.sku,
    required this.name,
    required this.price,
  });

  final OrderEntryController controller;
  final String sku;
  final String name;
  final double price;

  @override
  Widget build(BuildContext context) {
    final shopColors = context.color.shop;

    return Obx(() {
      final qty = controller.quantityFor(sku);
      return Container(
        padding: EdgeInsets.all(context.spacing.s8),
        decoration: BoxDecoration(
          color: shopColors.productCardBackground,
          borderRadius: BorderRadius.circular(context.radius.r6),
          border: Border.all(color: shopColors.statCardBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: shopColors.shopIconBackground,
                  borderRadius: BorderRadius.circular(context.radius.r6),
                ),
                child: Icon(
                  Icons.bakery_dining_outlined,
                  color: shopColors.shopIconForeground,
                  size: 28,
                ),
              ),
            ),
            Gap(context.spacing.s4),
            Row(
              children: [
                _StepperButton(
                  icon: Icons.remove,
                  onTap: () => controller.decrementQuantity(sku),
                ),
                Expanded(
                  child: Text(
                    context.formatCount(qty),
                    textAlign: TextAlign.center,
                    style: context.textStyle.bodyMedium.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
                _StepperButton(
                  icon: Icons.add,
                  onTap: () => controller.incrementQuantity(sku),
                ),
                IconButton(
                  onPressed: () => controller.removeProduct(sku),
                  icon: Icon(Icons.delete_outline, color: context.color.primary),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  iconSize: 16,
                ),
              ],
            ),
            Gap(context.spacing.s2),
            Text(
              name,
              style: context.textStyle.bodyMedium.copyWith(fontSize: 11),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              '৳${context.formatCurrency(price, includeSuffix: false)}',
              style: context.textStyle.bodyMedium.copyWith(
                fontWeight: FontWeight.w700,
                color: context.color.primary,
                fontSize: 12,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      );
    });
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(context.radius.r4),
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          border: Border.all(color: context.color.border),
          borderRadius: BorderRadius.circular(context.radius.r4),
        ),
        child: Icon(icon, size: 14),
      ),
    );
  }
}
