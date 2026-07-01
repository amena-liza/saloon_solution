import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../../core/extensions/currency_formatting.dart';
import '../../../../domain/entities/order_entity.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme.dart';
import '../controllers/order_submit_controller.dart';
import '../widgets/cart_quantity_stepper.dart';
import '../widgets/shop_app_bar.dart';

class OrderSubmitConfirmationPage extends GetView<OrderSubmitController> {
  const OrderSubmitConfirmationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final shopColors = context.color.shop;
    final syncColor = _syncStatusColor(
      controller.order.erpSyncStatus,
      shopColors.visitStatusGreen,
      shopColors.visitStatusRed,
      shopColors.visitStatusYellow,
      shopColors.visitStatusPurple,
    );

    return Scaffold(
      backgroundColor: context.color.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.color.scaffoldBackground,
        elevation: 0,
        leading: const ShopAppBarBackButton(),
        centerTitle: true,
        title: Text(
          context.locale.orderSubmitTitle,
          style: context.textStyle.headingSmall.copyWith(
            color: context.color.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(context.spacing.s16),
        child: Column(
          children: [
            Gap(context.spacing.s24),
            Icon(
              Icons.check_circle,
              color: shopColors.visitStatusGreen,
              size: 72,
            ),
            Gap(context.spacing.s24),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(context.spacing.s20),
              decoration: BoxDecoration(
                color: shopColors.cardBackground,
                borderRadius: BorderRadius.circular(context.radius.r12),
                boxShadow: [
                  BoxShadow(
                    color: shopColors.cardShadow,
                    blurRadius: context.spacing.s12,
                    offset: Offset(0, context.spacing.s4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    context.locale.orderSubmitSuccessHeading,
                    style: context.textStyle.bodyMedium.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Gap(context.spacing.s8),
                  Text(
                    context.locale.orderSubmitSuccessBody,
                    style: context.textStyle.bodyMedium.copyWith(
                      color: context.color.text.secondary,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Gap(context.spacing.s16),
                  const DashedDivider(),
                  Gap(context.spacing.s12),
                  _DetailRow(
                    label: context.locale.orderSubmitOrderNo,
                    value: '#${controller.order.id}',
                  ),
                  _DetailRow(
                    label: context.locale.orderSubmitShop,
                    value: controller.order.shopName,
                  ),
                  _DetailRow(
                    label: context.locale.orderSubmitTotal,
                    value: context.formatCurrencyCompactSymbol(
                      controller.order.total,
                    ),
                  ),
                  _DetailRow(
                    label: context.locale.orderSubmitErpStatus,
                    value: controller.syncStatusLabel(context),
                    valueColor: syncColor,
                    trailing: Icon(
                      _syncStatusIcon(controller.order.erpSyncStatus),
                      color: syncColor,
                      size: 16,
                    ),
                  ),
                  _DetailRow(
                    label: context.locale.orderSubmitDate,
                    value: controller.formatSubmittedDate(context),
                  ),
                ],
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => context.go(Routes.shops),
                style: OutlinedButton.styleFrom(
                  foregroundColor: context.color.primary,
                  side: BorderSide(color: context.color.primary),
                  padding: EdgeInsets.symmetric(vertical: context.spacing.s12),
                ),
                child: Text(context.locale.orderSubmitBackToShops),
              ),
            ),
            Gap(context.spacing.s16),
          ],
        ),
      ),
    );
  }

  Color _syncStatusColor(
    SyncStatus status,
    Color green,
    Color red,
    Color yellow,
    Color purple,
  ) {
    return switch (status) {
      SyncStatus.synced => green,
      SyncStatus.failed => red,
      SyncStatus.syncing => yellow,
      SyncStatus.pending => purple,
    };
  }

  IconData _syncStatusIcon(SyncStatus status) {
    return switch (status) {
      SyncStatus.synced => Icons.check_circle_outline,
      SyncStatus.failed => Icons.error_outline,
      SyncStatus.syncing => Icons.sync,
      SyncStatus.pending => Icons.schedule,
    };
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.trailing,
  });

  final String label;
  final String value;
  final Color? valueColor;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.spacing.s8),
      child: Row(
        children: [
          Text(
            label,
            style: context.textStyle.bodyMedium.copyWith(
              color: context.color.text.secondary,
              fontSize: 12,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: context.textStyle.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 12,
              color: valueColor,
            ),
          ),
          if (trailing != null) ...[
            Gap(context.spacing.s4),
            trailing!,
          ],
        ],
      ),
    );
  }
}
