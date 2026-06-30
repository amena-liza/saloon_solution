import '../../domain/entities/shop_entity.dart';
import '../../domain/repositories/shop_repository.dart';

class ShopRepositoryImpl implements ShopRepository {
  ShopRepositoryImpl() : _shops = List<Shop>.from(_seedShops);

  final List<Shop> _shops;

  static final List<Shop> _seedShops = [
  Shop(
    id: 'shop-001',
    name: 'আল-আমিন শপ',
    area: 'বগুড়া',
    subArea: 'সদর',
    address: 'বগুড়া সদর, মেইন রোড',
    phone: '01711111111',
    visitStatus: ShopVisitStatus.visitCompleted,
    tag: ShopTag.regular,
    dueAmount: 0,
    invoiceCount: 0,
    lastOrderDays: 12,
    lastOrderDate: 'মার্চ ১৯',
    monthlyAverage: 5200,
    paymentSpeedDays: 30,
    openingBalance: 0,
    closingBalance: 0,
    gpsVerified: true,
    hasRecentOrder: false,
    isPendingVisit: false,
    detailTags: const [ShopTag.regular],
    recentOrders: const [
      OrderSummary(
        date: 'মার্চ ১৯',
        itemSummary: 'কেক ২০০ গ্রাম x ৪০',
        amount: 44000,
      ),
    ],
  ),
  Shop(
    id: 'shop-002',
    name: 'মিন ট্রেডার্স',
    area: 'বগুড়া',
    subArea: 'শিবগঞ্জ',
    address: 'শিবগঞ্জ বাজার',
    phone: '01722222222',
    visitStatus: ShopVisitStatus.active,
    tag: ShopTag.risky,
    dueAmount: 125000,
    invoiceCount: 2,
    lastOrderDays: 45,
    lastOrderDate: 'ফেব্রু ৪',
    monthlyAverage: 8900,
    paymentSpeedDays: 98,
    openingBalance: 0,
    closingBalance: 0,
    gpsVerified: true,
    hasRecentOrder: true,
    isPendingVisit: false,
    bottomStatusLabel: 'বকেয়া বেশি',
    detailTags: const [
      ShopTag.riskyEnvironment,
      ShopTag.highValue,
      ShopTag.longBreak,
    ],
    recentOrders: const [
      OrderSummary(
        date: 'ফেব্রু ৪',
        itemSummary: 'বিস্কুট x ৬০',
        amount: 32000,
      ),
      OrderSummary(
        date: 'জানু ১৫',
        itemSummary: 'ভাজা সেমাই ৫০০ গ্রাম x ২০',
        amount: 9600,
      ),
    ],
  ),
  Shop(
    id: 'shop-003',
    name: 'রহিম স্টোর',
    area: 'বগুড়া',
    subArea: 'ধুনট',
    address: 'ধুনট উপজেলা',
    phone: '01733333333',
    visitStatus: ShopVisitStatus.inactive,
    tag: ShopTag.slowPayment,
    dueAmount: 45000,
    invoiceCount: 1,
    lastOrderDays: 68,
    lastOrderDate: 'মার্চ ১৯',
    monthlyAverage: 7600,
    paymentSpeedDays: 98,
    openingBalance: 0,
    closingBalance: 0,
    gpsVerified: false,
    hasRecentOrder: false,
    isPendingVisit: true,
    detailTags: const [ShopTag.slowPayment],
    recentOrders: const [
      OrderSummary(
        date: 'মার্চ ১৯',
        itemSummary: 'কেক ২০০ গ্রাম x ৪০, বিস্কুট x ৬০',
        amount: 88400,
      ),
    ],
  ),
  Shop(
    id: 'shop-004',
    name: 'শিবগঞ্জ শাখা',
    area: 'বগুড়া',
    subArea: 'শিবগঞ্জ',
    address: 'শিবগঞ্জ মেইন রোড',
    phone: '01744444444',
    visitStatus: ShopVisitStatus.onboarding,
    tag: ShopTag.newCustomer,
    dueAmount: 0,
    invoiceCount: 0,
    lastOrderDays: 5,
    lastOrderDate: 'এপ্রিল ২',
    monthlyAverage: 3000,
    paymentSpeedDays: 0,
    openingBalance: 0,
    closingBalance: 0,
    gpsVerified: true,
    hasRecentOrder: true,
    isPendingVisit: true,
    detailTags: const [ShopTag.newCustomer],
    recentOrders: const [],
  ),
  Shop(
    id: 'shop-005',
    name: 'ধুনট শাখা',
    area: 'বগুড়া',
    subArea: 'ধুনট',
    address: 'ধুনট বাজার',
    phone: '01755555555',
    visitStatus: ShopVisitStatus.closed,
    tag: ShopTag.closed,
    dueAmount: 0,
    invoiceCount: 0,
    lastOrderDays: 120,
    lastOrderDate: 'ডিসে ১০',
    monthlyAverage: 0,
    paymentSpeedDays: 0,
    openingBalance: 0,
    closingBalance: 0,
    gpsVerified: false,
    hasRecentOrder: false,
    isPendingVisit: false,
    detailTags: const [ShopTag.closed],
    recentOrders: const [],
  ),
  Shop(
    id: 'shop-006',
    name: 'মিরা ট্রেডার্স',
    area: 'বগুড়া',
    subArea: 'উত্তর',
    address: 'উত্তর বগুড়া',
    phone: '01766666666',
    visitStatus: ShopVisitStatus.active,
    tag: ShopTag.risky,
    dueAmount: 612500,
    invoiceCount: 3,
    lastOrderDays: 68,
    lastOrderDate: 'মার্চ ১৯',
    monthlyAverage: 7600,
    paymentSpeedDays: 98,
    openingBalance: 0,
    closingBalance: 0,
    gpsVerified: true,
    hasRecentOrder: true,
    isPendingVisit: false,
    bottomStatusLabel: 'বকেয়া বেশি',
    detailTags: const [
      ShopTag.riskyEnvironment,
      ShopTag.highValue,
      ShopTag.longBreak,
    ],
    recentOrders: const [
      OrderSummary(
        date: 'মার্চ ১৯',
        itemSummary: 'কেক ২০০ গ্রাম x ৪০, বিস্কুট x ৬০',
        amount: 88400,
      ),
      OrderSummary(
        date: 'ফেব্রু ২০',
        itemSummary: 'ভাজা সেমাই ৫০০ গ্রাম x ১০',
        amount: 4800,
      ),
      OrderSummary(
        date: 'জানু ৫',
        itemSummary: 'লাচ্ছা সেমাই x ৩০',
        amount: 15000,
      ),
      OrderSummary(
        date: 'ডিসে ২৮',
        itemSummary: 'ব্রেড x ৫০',
        amount: 2500,
      ),
      OrderSummary(
        date: 'ডিসে ১০',
        itemSummary: 'কুকিজ মিক্স x ২০',
        amount: 8000,
      ),
    ],
  ),
  ];

  @override
  Future<List<Shop>> getShops({ShopListFilter filter = ShopListFilter.all}) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return _applyFilter(_shops, filter);
  }

  @override
  Future<Shop?> getShopById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    try {
      return _shops.firstWhere((shop) => shop.id == id);
    } on StateError {
      return null;
    }
  }

  @override
  Future<ShopFilterCounts> getFilterCounts() async {
    await Future<void>.delayed(const Duration(milliseconds: 50));
    return ShopFilterCounts(
      all: _shops.length,
      hasDue: _shops.where((s) => s.dueAmount > 0).length,
      newOrder: _shops.where((s) => s.hasRecentOrder).length,
      pendingVisit: _shops.where((s) => s.isPendingVisit).length,
    );
  }

  @override
  Future<Shop> createShop(ShopDraft draft) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    final newShop = Shop(
      id: 'shop-${_shops.length + 1}',
      name: draft.name,
      area: draft.area,
      subArea: draft.subArea,
      address: draft.address,
      phone: draft.phone,
      alternatePhone: draft.alternatePhone,
      type: draft.type,
      visitStatus: ShopVisitStatus.onboarding,
      tag: ShopTag.newCustomer,
      dueAmount: 0,
      invoiceCount: 0,
      lastOrderDays: 0,
      lastOrderDate: '-',
      monthlyAverage: 0,
      paymentSpeedDays: 0,
      openingBalance: 0,
      closingBalance: 0,
      gpsVerified: draft.lat != null && draft.lng != null,
      hasRecentOrder: false,
      isPendingVisit: true,
      registeredDate: draft.registeredDate,
      lat: draft.lat,
      lng: draft.lng,
      detailTags: const [ShopTag.newCustomer],
      recentOrders: const [],
    );
    _shops.insert(0, newShop);
    return newShop;
  }

  @override
  Future<List<Shop>> searchShops(String query) async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    if (query.trim().isEmpty) return List<Shop>.from(_shops);
    final lower = query.toLowerCase();
    return _shops
        .where(
          (shop) =>
              shop.name.toLowerCase().contains(lower) ||
              shop.area.toLowerCase().contains(lower) ||
              shop.subArea.toLowerCase().contains(lower),
        )
        .toList();
  }

  @override
  Future<ShopVerificationStatus> getVerificationStatus() async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    return const ShopVerificationStatus(
      duplicateCheck: true,
      areaVerified: true,
      gpsVerified: true,
    );
  }

  @override
  Future<List<Shop>> getNearbyShops(String currentShopId) async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    return _shops.where((s) => s.id != currentShopId).take(3).toList();
  }

  List<Shop> _applyFilter(List<Shop> shops, ShopListFilter filter) {
    return switch (filter) {
      ShopListFilter.all => shops,
      ShopListFilter.hasDue => shops.where((s) => s.dueAmount > 0).toList(),
      ShopListFilter.newOrder =>
        shops.where((s) => s.hasRecentOrder).toList(),
      ShopListFilter.pendingVisit =>
        shops.where((s) => s.isPendingVisit).toList(),
    };
  }
}
