import '../entities/shop_entity.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts({String? category});

  Future<List<Product>> getAiSuggestedProducts(String shopId);

  Future<List<ProductCategory>> getCategories();
}
