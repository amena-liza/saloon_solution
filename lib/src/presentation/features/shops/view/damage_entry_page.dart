import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../../core/extensions/currency_formatting.dart';
import '../../../../domain/entities/order_entity.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme.dart';
import '../controllers/damage_entry_controller.dart';
import '../widgets/shop_app_bar.dart';

class DamageEntryPage extends GetView<DamageEntryController> {
  const DamageEntryPage({super.key});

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
          context.locale.damageEntryTitle,
          style: context.textStyle.headingSmall.copyWith(
            color: context.color.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(context.spacing.s16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _SummaryCard(controller: controller),
            Gap(context.spacing.s20),
            Text(
              context.locale.damageReasonTitle,
              style: context.textStyle.bodyMedium.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Gap(context.spacing.s8),
            ...DamageReason.values.map(
              (reason) => Padding(
                padding: EdgeInsets.only(bottom: context.spacing.s8),
                child: _ReasonCard(reason: reason, controller: controller),
              ),
            ),
            Gap(context.spacing.s12),
            Text(
              context.locale.damageProofTitle,
              style: context.textStyle.bodyMedium.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Gap(context.spacing.s8),
            _ProofUploadBox(controller: controller),
            Gap(context.spacing.s24),
            Obx(
              () => SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: controller.isSubmitting.value
                      ? null
                      : () => _onSubmit(context),
                  style: FilledButton.styleFrom(
                    backgroundColor: context.color.primary,
                    padding: EdgeInsets.symmetric(
                      vertical: context.spacing.s12,
                    ),
                  ),
                  child: controller.isSubmitting.value
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(context.locale.damageSubmitEntry),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onSubmit(BuildContext context) async {
    final success = await controller.submit();
    if (!context.mounted) return;
    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.locale.damageReasonTitle),
        ),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.locale.damageSubmitSuccess)),
    );
    context.goNamed(
      Routes.shopDetail,
      pathParameters: {'shopId': controller.shopId},
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.controller});

  final DamageEntryController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(context.spacing.s20),
      decoration: BoxDecoration(
        color: context.color.shop.cardBackground,
        border: Border.all(color: context.color.border),
        borderRadius: BorderRadius.circular(context.radius.r12),
      ),
      child: Column(
        children: [
          Text(
            controller.shopName,
            style: context.textStyle.bodyMedium.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
          Gap(context.spacing.s12),
          Text(
            context.formatCurrencyCompactSymbol(controller.totalDamageAmount),
            style: context.textStyle.headingSmall.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 28,
            ),
          ),
          Gap(context.spacing.s8),
          Text(
            context.locale.damageEntryDueCaption(
              context.formatCurrency(
                controller.dueAmount,
                includeSuffix: false,
              ),
            ),
            style: context.textStyle.bodyMedium.copyWith(
              color: context.color.text.secondary,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ReasonCard extends StatelessWidget {
  const _ReasonCard({
    required this.reason,
    required this.controller,
  });

  final DamageReason reason;
  final DamageEntryController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isSelected = controller.selectedReason.value == reason;
      return InkWell(
        onTap: () => controller.selectedReason.value = reason,
        borderRadius: BorderRadius.circular(context.radius.r6),
        child: Container(
          padding: EdgeInsets.all(context.spacing.s12),
          decoration: BoxDecoration(
            border: Border.all(
              color: isSelected
                  ? context.color.primary
                  : context.color.border,
            ),
            borderRadius: BorderRadius.circular(context.radius.r6),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Radio<DamageReason>(
                    value: reason,
                    groupValue: controller.selectedReason.value,
                    onChanged: (v) => controller.selectedReason.value = v,
                    activeColor: context.color.primary,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  Expanded(
                    child: Text(
                      context.locale.damageReasonLabel(reason),
                      style: context.textStyle.bodyMedium.copyWith(
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
              if (reason == DamageReason.other && isSelected) ...[
                Gap(context.spacing.s8),
                TextField(
                  onChanged: (v) => controller.otherReasonText.value = v,
                  decoration: InputDecoration(
                    hintText: context.locale.damageOtherReasonHint,
                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(context.radius.r6),
                    ),
                    contentPadding: EdgeInsets.all(context.spacing.s12),
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    });
  }
}

class _ProofUploadBox extends StatelessWidget {
  const _ProofUploadBox({required this.controller});

  final DamageEntryController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final hasImage = controller.proofImagePath.value != null;
      return InkWell(
        onTap: controller.pickProofImage,
        borderRadius: BorderRadius.circular(context.radius.r6),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: context.spacing.s32),
          decoration: BoxDecoration(
            border: Border.all(
              color: context.color.primary.withValues(alpha: 0.5),
              style: BorderStyle.solid,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(context.radius.r6),
            color: context.color.shop.aiCardBackground.withValues(alpha: 0.3),
          ),
          child: Column(
            children: [
              Icon(
                hasImage ? Icons.check_circle : Icons.camera_alt_outlined,
                color: hasImage
                    ? context.color.shop.visitStatusGreen
                    : context.color.primary,
                size: 36,
              ),
              Gap(context.spacing.s8),
              Text(
                context.locale.damageProofCaption,
                style: context.textStyle.bodyMedium.copyWith(
                  color: context.color.text.secondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
