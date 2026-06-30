import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../../core/extensions/currency_formatting.dart';
import '../../../../domain/entities/shop_entity.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../controllers/add_shop_controller.dart';
import '../widgets/shop_app_bar.dart';
import '../controllers/shop_list_controller.dart';

class AddShopPage extends GetView<AddShopController> {
  const AddShopPage({super.key});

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
          context.locale.shopAddTitle,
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
        return ListView(
          padding: EdgeInsets.all(context.spacing.s16),
          children: [
            _AiAssistantCard(status: controller.verificationStatus.value),
            Gap(context.spacing.s20),
            _SectionHeader(title: context.locale.shopInfoSection),
            Gap(context.spacing.s12),
            _LabeledField(
              label: context.locale.shopNameLabel,
              child: TextField(
                onChanged: (v) => controller.name.value = v,
                decoration: InputDecoration(
                  hintText: context.locale.shopNamePlaceholder,
                ),
              ),
            ),
            Gap(context.spacing.s12),
            _LabeledField(
              label: context.locale.shopTypeLabel,
              child: Obx(() {
                return DropdownButtonFormField<ShopType>(
                  initialValue: controller.selectedType.value,
                  hint: Text(context.locale.shopTypePlaceholder),
                  items: controller.shopTypes
                      .map(
                        (type) => DropdownMenuItem<ShopType>(
                          value: type,
                          child: Text(context.locale.shopTypeName(type)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => controller.selectedType.value = v,
                );
              }),
            ),
            Gap(context.spacing.s12),
            _LabeledField(
              label: context.locale.shopMobileLabel,
              child: TextField(
                keyboardType: TextInputType.phone,
                onChanged: (v) => controller.phone.value = v,
                decoration: InputDecoration(
                  hintText: context.locale.shopMobilePlaceholder,
                  prefixIcon: const Icon(Icons.phone_outlined),
                ),
              ),
            ),
            Gap(context.spacing.s12),
            _LabeledField(
              label: context.locale.shopAltMobileLabel,
              child: TextField(
                keyboardType: TextInputType.phone,
                onChanged: (v) => controller.alternatePhone.value = v,
                decoration: InputDecoration(
                  hintText: context.locale.shopMobilePlaceholder,
                  prefixIcon: const Icon(Icons.phone_outlined),
                ),
              ),
            ),
            Gap(context.spacing.s20),
            _SectionHeader(title: context.locale.shopAddressSection),
            Gap(context.spacing.s12),
            _LabeledField(
              label: context.locale.shopAreaLabel,
              child: TextField(
                onChanged: (v) => controller.area.value = v,
                decoration: InputDecoration(
                  // TODO: screenshot showed wrong placeholder; using correct copy
                  hintText: context.locale.shopAreaPlaceholder,
                ),
              ),
            ),
            Gap(context.spacing.s12),
            _LabeledField(
              label: context.locale.shopSubAreaLabel,
              child: TextField(
                onChanged: (v) => controller.subArea.value = v,
                decoration: InputDecoration(
                  hintText: context.locale.shopSubAreaPlaceholder,
                ),
              ),
            ),
            Gap(context.spacing.s12),
            _LabeledField(
              label: context.locale.shopFullAddressLabel,
              child: TextField(
                onChanged: (v) => controller.address.value = v,
                maxLines: 2,
                decoration: InputDecoration(
                  hintText: context.locale.shopFullAddressPlaceholder,
                ),
              ),
            ),
            Gap(context.spacing.s12),
            _LabeledField(
              label: context.locale.shopRegDateLabel,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: (v) => controller.regDay.value = v,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: context.locale.shopRegDay,
                      ),
                    ),
                  ),
                  Gap(context.spacing.s8),
                  Expanded(
                    child: TextField(
                      onChanged: (v) => controller.regMonth.value = v,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: context.locale.shopRegMonth,
                      ),
                    ),
                  ),
                  Gap(context.spacing.s8),
                  Expanded(
                    child: TextField(
                      onChanged: (v) => controller.regYear.value = v,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: context.locale.shopRegYear,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Gap(context.spacing.s20),
            _GpsSection(controller: controller),
            Gap(context.spacing.s24),
            Obx(() {
              return FilledButton(
                onPressed: controller.isSaving.value ? null : _onSave,
                style: FilledButton.styleFrom(
                  backgroundColor: context.color.primary,
                  minimumSize: const Size(double.infinity, 48),
                ),
                child: controller.isSaving.value
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(context.locale.shopSaveButton),
              );
            }),
            Gap(context.spacing.s12),
            OutlinedButton(
              onPressed: () => context.pop(),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                side: BorderSide(color: context.color.border),
              ),
              child: Text(context.locale.shopCancelButton),
            ),
          ],
        );
      }),
    );
  }

  Future<void> _onSave() async {
    final success = await controller.saveShop();
    if (!success) return;
    if (Get.isRegistered<ShopListController>()) {
      await Get.find<ShopListController>().refreshAfterAdd();
    }
    Get.context?.pop();
  }
}

class _AiAssistantCard extends StatelessWidget {
  const _AiAssistantCard({required this.status});

  final ShopVerificationStatus? status;

  @override
  Widget build(BuildContext context) {
    final shopColors = context.color.shop;
    final checks = [
      (context.locale.shopAiDuplicateCheck, status?.duplicateCheck ?? false),
      (context.locale.shopAiAreaVerify, status?.areaVerified ?? false),
      (context.locale.shopAiGpsVerify, status?.gpsVerified ?? false),
    ];

    return Container(
      padding: EdgeInsets.all(context.spacing.s16),
      decoration: BoxDecoration(
        color: shopColors.aiCardBackground,
        borderRadius: BorderRadius.circular(context.radius.r12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(context.spacing.s8),
                decoration: BoxDecoration(
                  color: shopColors.aiIconBackground,
                  borderRadius: BorderRadius.circular(context.radius.r6),
                ),
                child: Icon(
                  Icons.auto_awesome,
                  color: context.color.primary,
                  size: 20,
                ),
              ),
              Gap(context.spacing.s12),
              Text(
                context.locale.shopAiAssistant,
                style: context.textStyle.bodyMedium.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          Gap(context.spacing.s8),
          Text(
            context.locale.shopAiAssistantBody,
            style: context.textStyle.bodyMedium.copyWith(
              color: context.color.text.secondary,
              fontSize: 13,
            ),
          ),
          Gap(context.spacing.s12),
          ...checks.map(
            (check) => Padding(
              padding: EdgeInsets.only(bottom: context.spacing.s4),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    color: check.$2
                        ? context.color.success
                        : context.color.disabled,
                    size: 18,
                  ),
                  Gap(context.spacing.s8),
                  Text(check.$1, style: context.textStyle.bodyMedium),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: context.textStyle.bodyMedium.copyWith(
        fontWeight: FontWeight.w700,
        decoration: TextDecoration.underline,
        decorationColor: context.color.primary,
      ),
    );
  }
}

class _LabeledField extends StatelessWidget {
  const _LabeledField({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: context.textStyle.bodyMedium.copyWith(
            fontWeight: FontWeight.w500,
            fontSize: 13,
          ),
        ),
        Gap(context.spacing.s6),
        child,
      ],
    );
  }
}

class _GpsSection extends StatelessWidget {
  const _GpsSection({required this.controller});

  final AddShopController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.location_on_outlined, color: context.color.primary),
            Gap(context.spacing.s8),
            Text(
              context.locale.shopGpsSection,
              style: context.textStyle.bodyMedium.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        Gap(context.spacing.s8),
        Text(
          context.locale.shopGpsLabel,
          style: context.textStyle.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        Gap(context.spacing.s4),
        Text(
          context.locale.shopGpsCaption,
          style: context.textStyle.bodyMedium.copyWith(
            color: context.color.text.secondary,
            fontSize: 13,
          ),
        ),
        Gap(context.spacing.s12),
        Align(
          alignment: Alignment.centerRight,
          child: OutlinedButton.icon(
            onPressed: controller.captureLocation,
            icon: const Icon(Icons.my_location_outlined),
            label: Text(context.locale.shopGpsButton),
          ),
        ),
      ],
    );
  }
}
