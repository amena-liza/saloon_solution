import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../../domain/entities/shop_entity.dart';
import '../../../../domain/repositories/shop_repository.dart';

class AddShopController extends GetxController {
  AddShopController({required ShopRepository shopRepository})
      : _shopRepository = shopRepository;

  final ShopRepository _shopRepository;

  final isLoading = false.obs;
  final isSaving = false.obs;
  final verificationStatus = Rxn<ShopVerificationStatus>();

  final name = ''.obs;
  final selectedType = Rxn<ShopType>();
  final phone = ''.obs;
  final alternatePhone = ''.obs;
  final area = ''.obs;
  final subArea = ''.obs;
  final address = ''.obs;
  final regDay = ''.obs;
  final regMonth = ''.obs;
  final regYear = ''.obs;
  final lat = Rxn<double>();
  final lng = Rxn<double>();

  final validationErrors = <String, String>{}.obs;

  List<ShopType> get shopTypes => ShopType.values;

  @override
  void onInit() {
    super.onInit();
    _loadVerification();
  }

  Future<void> _loadVerification() async {
    isLoading.value = true;
    try {
      verificationStatus.value =
          await _shopRepository.getVerificationStatus();
    } finally {
      isLoading.value = false;
    }
  }

  void captureLocation() {
    // TODO: geolocator — capture real GPS
    lat.value = 24.8467;
    lng.value = 89.3779;
    debugPrint('GPS captured: ${lat.value}, ${lng.value}');
  }

  bool validate() {
    validationErrors.clear();
    if (name.value.trim().isEmpty) {
      validationErrors['name'] = 'required';
    }
    if (selectedType.value == null) {
      validationErrors['type'] = 'required';
    }
    if (phone.value.trim().isEmpty) {
      validationErrors['phone'] = 'required';
    }
    if (area.value.trim().isEmpty) {
      validationErrors['area'] = 'required';
    }
    if (subArea.value.trim().isEmpty) {
      validationErrors['subArea'] = 'required';
    }
    if (address.value.trim().isEmpty) {
      validationErrors['address'] = 'required';
    }
    if (regDay.value.trim().isEmpty ||
        regMonth.value.trim().isEmpty ||
        regYear.value.trim().isEmpty) {
      validationErrors['date'] = 'required';
    }
    return validationErrors.isEmpty;
  }

  Future<bool> saveShop() async {
    if (!validate()) return false;
    isSaving.value = true;
    try {
      final day = int.tryParse(regDay.value) ?? 1;
      final month = int.tryParse(regMonth.value) ?? 1;
      final year = int.tryParse(regYear.value) ?? DateTime.now().year;
      final draft = ShopDraft(
        name: name.value.trim(),
        type: selectedType.value!,
        phone: phone.value.trim(),
        alternatePhone: alternatePhone.value.trim().isEmpty
            ? null
            : alternatePhone.value.trim(),
        area: area.value.trim(),
        subArea: subArea.value.trim(),
        address: address.value.trim(),
        registeredDate: DateTime(year, month, day),
        lat: lat.value,
        lng: lng.value,
      );
      await _shopRepository.createShop(draft);
      return true;
    } finally {
      isSaving.value = false;
    }
  }
}
