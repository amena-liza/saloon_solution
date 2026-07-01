import '../entities/order_entity.dart';

abstract class OrderRepository {
  Future<void> setCartQuantity(
    String shopId,
    String sku, {
    required int quantity,
  });

  Future<void> removeCartLine(String shopId, String sku);

  Future<CartSummaryData> getCartSummary(String shopId);

  int getCartItemCount(String shopId);

  Future<void> saveDraft(String shopId);

  Future<Order> submitOrder(String shopId, {required String shopName});

  Future<void> syncCartFromSkuQuantities(
    String shopId,
    Map<String, int> quantities,
  );
}
