import 'package:get/get.dart';

import '../../../../domain/entities/shop_entity.dart';
import '../../../../domain/repositories/product_repository.dart';

class OrderEntryController extends GetxController {
  OrderEntryController({
    required ProductRepository productRepository,
    required this.shopId,
    required this.shopName,
    required this.shopArea,
    required this.shopSubArea,
  }) : _productRepository = productRepository;

  final ProductRepository _productRepository;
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

  String get shopSubtitle => '$shopName, $shopArea, $shopSubArea';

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
    } finally {
      isLoading.value = false;
    }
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
  }

  int quantityFor(String sku) => quantities[sku] ?? 0;

  void incrementQuantity(String sku) {
    quantities[sku] = quantityFor(sku) + 1;
    quantities.refresh();
  }

  void decrementQuantity(String sku) {
    final current = quantityFor(sku);
    if (current > 0) {
      quantities[sku] = current - 1;
      quantities.refresh();
    }
  }

  void removeProduct(String sku) {
    quantities.remove(sku);
    quantities.refresh();
  }
}
