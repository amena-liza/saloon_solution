import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../../core/extensions/currency_formatting.dart';
import '../../../../domain/entities/damage_entity.dart';
import '../../../../domain/entities/order_entity.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../controllers/damage_deduction_controller.dart';
import '../widgets/cart_quantity_stepper.dart';
import '../widgets/shop_app_bar.dart';

class DamageDeductionPage extends GetView<DamageDeductionController> {
  const DamageDeductionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final shopColors = context.color.shop;

    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.color.scaffoldBackground,
        elevation: 0,
        leading: const ShopAppBarBackButton(),
        centerTitle: true,
        title: Text(
          context.locale.damageDeductionTitle,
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
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.spacing.s16),
              child: _FilterTabs(controller: controller),
            ),
            Gap(context.spacing.s12),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: context.spacing.s16),
                child: Container(
                  decoration: BoxDecoration(
                    color: shopColors.aiCardBackground.withValues(alpha: 0.35),
                    border: Border.all(color: context.color.border),
                    borderRadius: BorderRadius.circular(context.radius.r6),
                  ),
                  child: ListView.separated(
                    padding: EdgeInsets.zero,
                    itemCount: controller.invoices.length,
                    separatorBuilder: (_, __) => Divider(
                      height: 1,
                      color: context.color.border,
                    ),
                    itemBuilder: (context, index) {
                      final invoice = controller.invoices[index];
                      return _InvoiceRow(
                        invoice: invoice,
                        isSelected: controller.selectedInvoiceIds
                            .contains(invoice.id),
                        onToggle: () => controller.toggleInvoice(invoice.id),
                      );
                    },
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(context.spacing.s16),
              child: Column(
                children: [
                  const DashedDivider(),
                  Gap(context.spacing.s12),
                  Obx(
                    () => Row(
                      children: [
                        Text(
                          context.locale.damageTotalDamage,
                          style: context.textStyle.bodyMedium.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          context.formatCurrencyCompactSymbol(
                            controller.totalDamageAmount,
                          ),
                          style: context.textStyle.bodyMedium.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Gap(context.spacing.s16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: controller.selectedInvoiceIds.isEmpty
                          ? null
                          : () {
                              context.pushNamed(
                                Routes.shopDamageEntry,
                                pathParameters: {
                                  'shopId': controller.shopId,
                                },
                                extra: {
                                  'shopName': controller.shopName,
                                  'dueAmount': controller.dueAmount,
                                  'totalDamageAmount':
                                      controller.totalDamageAmount,
                                  'invoiceIds': controller.selectedIds,
                                },
                              );
                            },
                      style: FilledButton.styleFrom(
                        backgroundColor: context.color.primary,
                        padding: EdgeInsets.symmetric(
                          vertical: context.spacing.s12,
                        ),
                      ),
                      child: Text(context.locale.damageNext),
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
}

class _FilterTabs extends StatelessWidget {
  const _FilterTabs({required this.controller});

  final DamageDeductionController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final selected = controller.selectedFilter.value;
      return Row(
        children: [
          _TabChip(
            label: context.locale.damageTabUnpaid,
            isSelected: selected == InvoiceFilterTab.unpaid,
            onTap: () =>
                controller.onFilterChanged(InvoiceFilterTab.unpaid),
          ),
          Gap(context.spacing.s8),
          _TabChip(
            label: context.locale.damageTabPaid,
            isSelected: selected == InvoiceFilterTab.paid,
            onTap: () => controller.onFilterChanged(InvoiceFilterTab.paid),
          ),
          Gap(context.spacing.s8),
          _TabChip(
            label: context.locale.damageTabAll,
            isSelected: selected == InvoiceFilterTab.all,
            onTap: () => controller.onFilterChanged(InvoiceFilterTab.all),
          ),
        ],
      );
    });
  }
}

class _TabChip extends StatelessWidget {
  const _TabChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: context.spacing.s8),
          decoration: BoxDecoration(
            color: isSelected ? context.color.primary : const Color(0xFFF0F0F0),
            borderRadius: BorderRadius.circular(context.radius.r6),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: context.textStyle.bodyMedium.copyWith(
              color: isSelected
                  ? context.color.onPrimary
                  : context.color.text.primary,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}

class _InvoiceRow extends StatelessWidget {
  const _InvoiceRow({
    required this.invoice,
    required this.isSelected,
    required this.onToggle,
  });

  final Invoice invoice;
  final bool isSelected;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final shopColors = context.color.shop;

    return InkWell(
      onTap: onToggle,
      child: Padding(
        padding: EdgeInsets.all(context.spacing.s12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _InvoiceCheckbox(isSelected: isSelected),
            Gap(context.spacing.s8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    invoice.invoiceNo,
                    style: context.textStyle.bodyMedium.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Gap(context.spacing.s2),
                  Text(
                    context.locale.damageInvoiceDateAgo(
                      invoice.dateLabel,
                      context.formatCount(invoice.daysAgo),
                    ),
                    style: context.textStyle.bodyMedium.copyWith(
                      color: context.color.text.secondary,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  context.formatCurrencyCompactSymbol(invoice.amount),
                  style: context.textStyle.bodyMedium.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Gap(context.spacing.s2),
                Text(
                  context.locale.damageInvoiceDamage(
                    context.formatCurrency(
                      invoice.damageAmount,
                      includeSuffix: false,
                    ),
                    context.formatCount(invoice.damagePercent),
                  ),
                  style: context.textStyle.bodyMedium.copyWith(
                    color: shopColors.visitStatusRed,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InvoiceCheckbox extends StatelessWidget {
  const _InvoiceCheckbox({required this.isSelected});

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final shopColors = context.color.shop;
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        color: isSelected ? shopColors.visitStatusGreen : Colors.transparent,
        border: Border.all(
          color: isSelected ? shopColors.visitStatusGreen : context.color.border,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(context.radius.r4),
      ),
      child: isSelected
          ? const Icon(Icons.check, color: Colors.white, size: 16)
          : null,
    );
  }
}
