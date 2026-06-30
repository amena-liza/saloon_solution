import '../../domain/entities/shop_entity.dart';
import '../../domain/repositories/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  final List<({String shopId, List<CartLine> lines})> _orders = [];

  @override
  Future<bool> submitOrder(String shopId, List<CartLine> lines) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    _orders.add((shopId: shopId, lines: List<CartLine>.from(lines)));
    return true;
  }
}
