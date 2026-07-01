import 'package:get/get.dart';

import '../../../../domain/entities/order_entity.dart';
import '../../../../domain/repositories/order_repository.dart';

class CartSummaryController extends GetxController {
  CartSummaryController({
    required OrderRepository orderRepository,
    required this.shopId,
    required this.shopName,
  }) : _orderRepository = orderRepository;

  final OrderRepository _orderRepository;
  final String shopId;
  final String shopName;

  final isLoading = true.obs;
  final isSaving = false.obs;
  final isSubmitting = false.obs;
  final cartSummary = Rxn<CartSummaryData>();

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  Future<void> loadCart() async {
    isLoading.value = true;
    try {
      cartSummary.value = await _orderRepository.getCartSummary(shopId);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> incrementLine(String sku) async {
    final line = cartSummary.value?.lines.firstWhereOrNull((l) => l.sku == sku);
    if (line == null) return;
    final nextQty = (line.isPackaged ? line.packCount! : line.quantity) + 1;
    await _orderRepository.setCartQuantity(shopId, sku, quantity: nextQty);
    await loadCart();
  }

  Future<void> decrementLine(String sku) async {
    final line = cartSummary.value?.lines.firstWhereOrNull((l) => l.sku == sku);
    if (line == null) return;
    final current = line.isPackaged ? line.packCount! : line.quantity;
    if (current <= 1) {
      await removeLine(sku);
      return;
    }
    await _orderRepository.setCartQuantity(shopId, sku, quantity: current - 1);
    await loadCart();
  }

  Future<void> removeLine(String sku) async {
    await _orderRepository.removeCartLine(shopId, sku);
    await loadCart();
  }

  Future<bool> saveDraft() async {
    isSaving.value = true;
    try {
      await _orderRepository.saveDraft(shopId);
      return true;
    } finally {
      isSaving.value = false;
    }
  }

  Future<Order?> submitOrder() async {
    isSubmitting.value = true;
    try {
      return await _orderRepository.submitOrder(
        shopId,
        shopName: shopName,
      );
    } finally {
      isSubmitting.value = false;
    }
  }
}
