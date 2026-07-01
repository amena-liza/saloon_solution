import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../../core/extensions/currency_formatting.dart';
import '../../../../domain/entities/order_entity.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../controllers/cart_summary_controller.dart';
import '../widgets/cart_quantity_stepper.dart';
import '../widgets/shop_app_bar.dart';

class CartSummaryPage extends GetView<CartSummaryController> {
  const CartSummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.color.scaffoldBackground,
        elevation: 0,
        leading: const ShopAppBarBackButton(),
        centerTitle: true,
        title: Text(
          context.locale.cartSummaryTitle,
          style: context.textStyle.headingSmall.copyWith(
            color: context.color.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: LoadingIndicator());
        }
        final summary = controller.cartSummary.value;
        if (summary == null || summary.lines.isEmpty) {
          return const Center(child: Text('Cart is empty'));
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(context.spacing.s16),
                children: [
                  Text(
                    context.locale.cartOrderItems,
                    style: context.textStyle.bodyMedium.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Gap(context.spacing.s12),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: context.color.border),
                      borderRadius: BorderRadius.circular(context.radius.r6),
                    ),
                    child: Column(
                      children: [
                        for (var i = 0; i < summary.lines.length; i++) ...[
                          if (i > 0)
                            Divider(height: 1, color: context.color.border),
                          _CartLineRow(
                            line: summary.lines[i],
                            onIncrement: () =>
                                controller.incrementLine(summary.lines[i].sku),
                            onDecrement: () =>
                                controller.decrementLine(summary.lines[i].sku),
                            onRemove: () =>
                                controller.removeLine(summary.lines[i].sku),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Gap(context.spacing.s16),
                  _TotalsCard(summary: summary),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(context.spacing.s16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: controller.isSaving.value
                          ? null
                          : () => _saveDraft(context),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: context.color.primary,
                        side: BorderSide(color: context.color.primary),
                        padding: EdgeInsets.symmetric(
                          vertical: context.spacing.s12,
                        ),
                      ),
                      child: controller.isSaving.value
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(
                              context.locale.cartSaveDraft,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 12),
                            ),
                    ),
                  ),
                  Gap(context.spacing.s12),
                  Expanded(
                    child: FilledButton(
                      onPressed: controller.isSubmitting.value
                          ? null
                          : () => _submitOrder(context),
                      style: FilledButton.styleFrom(
                        backgroundColor: context.color.primary,
                        padding: EdgeInsets.symmetric(
                          vertical: context.spacing.s12,
                        ),
                      ),
                      child: controller.isSubmitting.value
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              context.locale.cartSubmitOrder,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 12),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }

  Future<void> _saveDraft(BuildContext context) async {
    final ok = await controller.saveDraft();
    if (!context.mounted) return;
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.locale.cartDraftSaved)),
      );
      context.pop();
    }
  }

  Future<void> _submitOrder(BuildContext context) async {
    final order = await controller.submitOrder();
    if (!context.mounted || order == null) return;
    await context.pushNamed(
      Routes.orderSubmitConfirmation,
      pathParameters: {'shopId': controller.shopId},
      extra: {'order': order},
    );
  }
}

class _CartLineRow extends StatelessWidget {
  const _CartLineRow({
    required this.line,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  final CartLine line;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final qty = line.isPackaged ? line.packCount! : line.quantity;

    return Padding(
      padding: EdgeInsets.all(context.spacing.s12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      line.productName,
                      style: context.textStyle.bodyMedium.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    if (line.isPackaged) ...[
                      Gap(context.spacing.s4),
                      Text(
                        context.locale.cartPackLine(
                          context.formatCount(line.packCount!),
                          context.formatCount(line.unitsPerPackage!),
                        ),
                        style: context.textStyle.bodyMedium.copyWith(
                          color: context.color.text.secondary,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    context.formatCurrencyCompactSymbol(line.lineTotal),
                    style: context.textStyle.bodyMedium.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Gap(context.spacing.s2),
                  Text(
                    line.isPackaged
                        ? context.locale.cartUnitPricePerPiece(
                            context.formatCurrency(
                              line.unitPrice,
                              includeSuffix: false,
                            ),
                          )
                        : context.locale.cartUnitPriceTimesQty(
                            context.formatCurrency(
                              line.unitPrice,
                              includeSuffix: false,
                            ),
                            context.formatCount(qty),
                          ),
                    style: context.textStyle.bodyMedium.copyWith(
                      color: context.color.text.secondary,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Gap(context.spacing.s8),
          Align(
            alignment: Alignment.centerRight,
            child: CartQuantityStepper(
              quantity: qty,
              onDecrement: onDecrement,
              onIncrement: onIncrement,
              onRemove: onRemove,
              compact: true,
            ),
          ),
        ],
      ),
    );
  }
}

class _TotalsCard extends StatelessWidget {
  const _TotalsCard({required this.summary});

  final CartSummaryData summary;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.spacing.s16),
      decoration: BoxDecoration(
        border: Border.all(color: context.color.border),
        borderRadius: BorderRadius.circular(context.radius.r6),
      ),
      child: Column(
        children: [
          _TotalRow(
            label: context.locale.cartSubtotal,
            value: context.formatCurrencyCompactSymbol(summary.subtotal),
          ),
          Gap(context.spacing.s8),
          _TotalRow(
            label: context.locale.cartDiscount(
              context.formatCount(summary.discountPercent),
            ),
            value: '- ${context.formatCurrencyCompactSymbol(summary.discountAmount)}',
            valueColor: context.color.shop.visitStatusGreen,
          ),
          Gap(context.spacing.s8),
          const DashedDivider(),
          Gap(context.spacing.s8),
          _TotalRow(
            label: context.locale.cartTotal,
            value: context.formatCurrencyCompactSymbol(summary.total),
            isBold: true,
          ),
        ],
      ),
    );
  }
}

class _TotalRow extends StatelessWidget {
  const _TotalRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.isBold = false,
  });

  final String label;
  final String value;
  final Color? valueColor;
  final bool isBold;

  @override
  Widget build(BuildContext context) {
    final style = context.textStyle.bodyMedium.copyWith(
      fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
      fontSize: isBold ? 15 : 13,
    );
    return Row(
      children: [
        Text(label, style: style),
        const Spacer(),
        Text(
          value,
          style: style.copyWith(color: valueColor),
        ),
      ],
    );
  }
}
