import 'package:get/get.dart';

import '../../../../domain/entities/shop_entity.dart';
import '../../../../domain/repositories/order_repository.dart';
import '../../../../domain/repositories/product_repository.dart';

class OrderEntryController extends GetxController {
  OrderEntryController({
    required ProductRepository productRepository,
    required OrderRepository orderRepository,
    required this.shopId,
    required this.shopName,
    required this.shopArea,
    required this.shopSubArea,
  })  : _productRepository = productRepository,
        _orderRepository = orderRepository;

  final ProductRepository _productRepository;
  final OrderRepository _orderRepository;
  final String shopId;
  final String shopName;
  final String shopArea;
  final String shopSubArea;

  final isLoading = true.obs;
  final searchQuery = ''.obs;
  final selectedCategoryId = 'ai'.obs;
  final products = <Product>[].obs;
  final categories = <ProductCategory>[].obs;
  final quantities = <String, int>{}.obs;
  final cartItemCount = 0.obs;
  final cartSubtotal = 0.0.obs;

  String get shopSubtitle => '$shopName, $shopArea, $shopSubArea';

  bool get hasCartItems => cartItemCount.value > 0;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    isLoading.value = true;
    try {
      categories.assignAll(await _productRepository.getCategories());
      await _loadProducts();
      await _refreshCartBadge();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _refreshCartBadge() async {
    cartItemCount.value = _orderRepository.getCartItemCount(shopId);
    final summary = await _orderRepository.getCartSummary(shopId);
    cartSubtotal.value = summary.subtotal;
  }

  Future<void> _syncQuantitiesFromCart() async {
    final summary = await _orderRepository.getCartSummary(shopId);
    quantities.clear();
    for (final line in summary.lines) {
      quantities[line.sku] =
          line.isPackaged ? line.packCount! : line.quantity;
    }
    quantities.refresh();
  }

  Future<void> onCategorySelected(String categoryId) async {
    selectedCategoryId.value = categoryId;
    await _loadProducts();
  }

  Future<void> onSearchChanged(String query) async {
    searchQuery.value = query;
    await _loadProducts();
  }

  Future<void> _loadProducts() async {
    List<Product> result;
    if (selectedCategoryId.value == 'ai') {
      result = await _productRepository.getAiSuggestedProducts(shopId);
    } else {
      result = await _productRepository.getProducts(
        category: selectedCategoryId.value,
      );
    }
    if (searchQuery.value.trim().isNotEmpty) {
      final q = searchQuery.value.toLowerCase();
      result = result
          .where(
            (p) =>
                p.name.toLowerCase().contains(q) ||
                p.sku.toLowerCase().contains(q),
          )
          .toList();
    }
    products.assignAll(result);
    await _syncQuantitiesFromCart();
  }

  int quantityFor(String sku) => quantities[sku] ?? 0;

  Future<void> incrementQuantity(String sku) async {
    final next = quantityFor(sku) + 1;
    quantities[sku] = next;
    await _orderRepository.setCartQuantity(shopId, sku, quantity: next);
    quantities.refresh();
    await _refreshCartBadge();
  }

  Future<void> decrementQuantity(String sku) async {
    final current = quantityFor(sku);
    if (current > 0) {
      final next = current - 1;
      quantities[sku] = next;
      await _orderRepository.setCartQuantity(shopId, sku, quantity: next);
      quantities.refresh();
      await _refreshCartBadge();
    }
  }

  Future<void> removeProduct(String sku) async {
    quantities.remove(sku);
    await _orderRepository.removeCartLine(shopId, sku);
    quantities.refresh();
    await _refreshCartBadge();
  }
}
