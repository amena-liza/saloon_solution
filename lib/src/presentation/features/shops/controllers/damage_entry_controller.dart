import 'package:get/get.dart';

import '../../../../domain/entities/damage_entity.dart';
import '../../../../domain/entities/order_entity.dart';
import '../../../../domain/repositories/damage_repository.dart';

class DamageEntryController extends GetxController {
  DamageEntryController({
    required DamageRepository damageRepository,
    required this.shopId,
    required this.shopName,
    required this.dueAmount,
    required this.totalDamageAmount,
    required this.invoiceIds,
  }) : _damageRepository = damageRepository;

  final DamageRepository _damageRepository;
  final String shopId;
  final String shopName;
  final double dueAmount;
  final double totalDamageAmount;
  final List<String> invoiceIds;

  final selectedReason = Rxn<DamageReason>();
  final otherReasonText = ''.obs;
  final proofImagePath = Rxn<String>();
  final isSubmitting = false.obs;

  Future<bool> submit() async {
    if (selectedReason.value == null) return false;
    if (selectedReason.value == DamageReason.other &&
        otherReasonText.value.trim().isEmpty) {
      return false;
    }
    if (proofImagePath.value == null) return false;

    isSubmitting.value = true;
    try {
      final entry = DamageEntry(
        shopId: shopId,
        invoiceIds: invoiceIds,
        totalDamageAmount: totalDamageAmount,
        reason: selectedReason.value!,
        otherReasonText: selectedReason.value == DamageReason.other
            ? otherReasonText.value.trim()
            : null,
        proofImagePath: proofImagePath.value,
      );
      return await _damageRepository.submitDamageEntry(entry);
    } finally {
      isSubmitting.value = false;
    }
  }

  void pickProofImage() {
    // TODO: image_picker integration
    proofImagePath.value = 'mock://damage-proof.jpg';
  }
}
