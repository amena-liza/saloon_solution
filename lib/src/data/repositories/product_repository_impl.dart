import '../../domain/entities/shop_entity.dart';
import '../../domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  const ProductRepositoryImpl();

  static const _products = [
    Product(
      sku: 'SEM-500',
      name: 'ভাজা সেমাই ৫০০ গ্রাম',
      category: 'lachcha',
      price: 480,
      unitWeight: '৫০০ গ্রাম',
      isAiSuggested: true,
    ),
    Product(
      sku: 'BIS-200',
      name: 'বিস্কুট ২০০ গ্রাম',
      category: 'bread_biscuit',
      price: 120,
      unitWeight: '২০০ গ্রাম',
      isAiSuggested: true,
    ),
    Product(
      sku: 'CAK-200',
      name: 'কেক ২০০ গ্রাম',
      category: 'cookies',
      price: 220,
      unitWeight: '২০০ গ্রাম',
      isAiSuggested: true,
    ),
    Product(
      sku: 'BRD-400',
      name: 'স্লাইস ব্রেড ৪০০ গ্রাম',
      category: 'bread_biscuit',
      price: 55,
      unitWeight: '৪০০ গ্রাম',
      isAiSuggested: false,
    ),
    Product(
      sku: 'LAC-250',
      name: 'লাচ্ছা সেমাই ২৫০ গ্রাম',
      category: 'lachcha',
      price: 350,
      unitWeight: '২৫০ গ্রাম',
      isAiSuggested: true,
    ),
    Product(
      sku: 'CKY-150',
      name: 'ঐতিহ্য কুকিজ ১৫০ গ্রাম',
      category: 'cookies',
      price: 180,
      unitWeight: '১৫০ গ্রাম',
      isAiSuggested: false,
    ),
    Product(
      sku: 'BD-CAK-001',
      name: 'জন্মদিনের চকলেট কেক',
      category: 'cookies',
      price: 845,
      unitWeight: 'পিস',
      isAiSuggested: true,
    ),
  ];

  static const _categories = [
    ProductCategory(id: 'ai', labelKey: 'shopOrderCategoryAi'),
    ProductCategory(id: 'cookies', labelKey: 'shopOrderCategoryCookies'),
    ProductCategory(id: 'bread_biscuit', labelKey: 'shopOrderCategoryBread'),
    ProductCategory(id: 'lachcha', labelKey: 'shopOrderCategoryLachcha'),
  ];

  @override
  Future<List<Product>> getAllProducts() async {
    await Future<void>.delayed(const Duration(milliseconds: 50));
    return _products;
  }

  @override
  Future<List<Product>> getProducts({String? category}) async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    if (category == null || category == 'ai') {
      return _products.where((p) => p.isAiSuggested).toList();
    }
    return _products.where((p) => p.category == category).toList();
  }

  @override
  Future<List<Product>> getAiSuggestedProducts(String shopId) async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    return _products.where((p) => p.isAiSuggested).toList();
  }

  @override
  Future<List<ProductCategory>> getCategories() async {
    await Future<void>.delayed(const Duration(milliseconds: 50));
    return _categories;
  }
}
