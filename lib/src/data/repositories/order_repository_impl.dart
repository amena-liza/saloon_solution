import '../../domain/entities/order_entity.dart';
import '../../domain/repositories/order_repository.dart';
import '../../domain/repositories/product_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  OrderRepositoryImpl(this._productRepository);

  final ProductRepository _productRepository;

  final Map<String, Map<String, int>> _cartQuantities = {};
  final Map<String, double> _discountPercent = {};
  int _orderSeq = 842;

  static const _packSkus = {'BD-CAK-001': (5, 6)};

  @override
  Future<void> setCartQuantity(
    String shopId,
    String sku, {
    required int quantity,
  }) async {
    _cartQuantities.putIfAbsent(shopId, () => {});
    if (quantity <= 0) {
      _cartQuantities[shopId]!.remove(sku);
    } else {
      _cartQuantities[shopId]![sku] = quantity;
    }
  }

  @override
  Future<void> removeCartLine(String shopId, String sku) async {
    _cartQuantities[shopId]?.remove(sku);
  }

  @override
  Future<void> syncCartFromSkuQuantities(
    String shopId,
    Map<String, int> quantities,
  ) async {
    _cartQuantities[shopId] = Map<String, int>.from(quantities)
      ..removeWhere((_, qty) => qty <= 0);
  }

  @override
  int getCartItemCount(String shopId) {
    final cart = _cartQuantities[shopId];
    if (cart == null) return 0;
    return cart.values.fold(0, (sum, qty) => sum + qty);
  }

  @override
  Future<CartSummaryData> getCartSummary(String shopId) async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    final lines = await _buildLines(shopId);
    final subtotal = lines.fold<double>(0, (sum, line) => sum + line.lineTotal);
    final discountPercent = _discountPercent[shopId] ?? 2.0;
    final discountAmount = subtotal * discountPercent / 100;
    final total = subtotal - discountAmount;
    return CartSummaryData(
      lines: lines,
      subtotal: subtotal,
      discountPercent: discountPercent,
      discountAmount: discountAmount,
      total: total,
    );
  }

  @override
  Future<void> saveDraft(String shopId) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
  }

  @override
  Future<Order> submitOrder(
    String shopId, {
    required String shopName,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final summary = await getCartSummary(shopId);
    final now = DateTime.now();
    final datePart =
        '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}';
    _orderSeq++;
    final order = Order(
      id: 'ORD-$datePart-$_orderSeq',
      shopId: shopId,
      shopName: shopName,
      lines: summary.lines,
      subtotal: summary.subtotal,
      discountPercent: summary.discountPercent,
      discountAmount: summary.discountAmount,
      total: summary.total,
      isDraft: false,
      erpSyncStatus: SyncStatus.synced,
      submittedAt: now,
    );
    _cartQuantities.remove(shopId);
    return order;
  }

  Future<List<CartLine>> _buildLines(String shopId) async {
    final cart = _cartQuantities[shopId];
    if (cart == null || cart.isEmpty) return [];

    final products = await _productRepository.getAllProducts();
    final productMap = {for (final p in products) p.sku: p};

    return cart.entries.map((entry) {
      final product = productMap[entry.key];
      final packInfo = _packSkus[entry.key];
      if (packInfo != null) {
        return CartLine(
          sku: entry.key,
          productName: product?.name ?? entry.key,
          unitPrice: product?.price ?? 0,
          quantity: entry.value,
          packCount: entry.value,
          unitsPerPackage: packInfo.$2,
        );
      }
      return CartLine(
        sku: entry.key,
        productName: product?.name ?? entry.key,
        unitPrice: product?.price ?? 0,
        quantity: entry.value,
      );
    }).toList();
  }
}
