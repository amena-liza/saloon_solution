import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../domain/entities/shop_entity.dart';
import '../../../../domain/repositories/attendance_repository.dart';
import '../../../../domain/repositories/shop_repository.dart';
import '../../../core/router/routes.dart';

class ShopDetailsController extends GetxController {
  ShopDetailsController({
    required ShopRepository shopRepository,
    required AttendanceRepository attendanceRepository,
    required this.shopId,
  })  : _shopRepository = shopRepository,
        _attendanceRepository = attendanceRepository;

  final ShopRepository _shopRepository;
  final AttendanceRepository _attendanceRepository;
  final String shopId;

  final isLoading = true.obs;
  final isCheckingIn = false.obs;
  final shop = Rxn<Shop>();
  final nearbyShops = <Shop>[].obs;
  final isShopSwitcherExpanded = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadShop();
  }

  Future<void> loadShop() async {
    isLoading.value = true;
    try {
      shop.value = await _shopRepository.getShopById(shopId);
      nearbyShops.assignAll(
        await _shopRepository.getNearbyShops(shopId),
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> onCheckIn(BuildContext context) async {
    if (isCheckingIn.value) return;
    isCheckingIn.value = true;
    try {
      final result = await _attendanceRepository.checkIn(shopId);
      final currentShop = shop.value;
      if (!context.mounted) return;
      await context.pushNamed(
        Routes.checkIn,
        pathParameters: {'shopId': shopId},
        extra: {
          'result': result,
          'shopName': currentShop?.name ?? '',
          'shopArea': currentShop?.area ?? '',
          'shopSubArea': currentShop?.subArea ?? '',
        },
      );
    } finally {
      isCheckingIn.value = false;
    }
  }

  void onCallShop() {
    final phone = shop.value?.phone;
    if (phone == null) return;
    // TODO: url_launcher — launch tel:$phone
  }

  void toggleShopSwitcher() {
    isShopSwitcherExpanded.toggle();
    // TODO: confirm intended behavior for shop switcher expand
  }
}
