import '../entities/shop_entity.dart';

abstract class OrderRepository {
  Future<bool> submitOrder(String shopId, List<CartLine> lines);
}
