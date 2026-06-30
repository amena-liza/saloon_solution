import '../entities/shop_entity.dart';

abstract class ShopRepository {
  Future<List<Shop>> getShops({ShopListFilter filter = ShopListFilter.all});

  Future<Shop?> getShopById(String id);

  Future<ShopFilterCounts> getFilterCounts();

  Future<Shop> createShop(ShopDraft draft);

  Future<List<Shop>> searchShops(String query);

  Future<ShopVerificationStatus> getVerificationStatus();

  Future<List<Shop>> getNearbyShops(String currentShopId);
}
