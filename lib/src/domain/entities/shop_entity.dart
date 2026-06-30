enum ShopVisitStatus {
  visitCompleted,
  active,
  inactive,
  onboarding,
  closed,
}

enum ShopTag {
  regular,
  risky,
  slowPayment,
  newCustomer,
  closed,
  riskyEnvironment,
  highValue,
  longBreak,
}

enum ShopListFilter {
  all,
  hasDue,
  newOrder,
  pendingVisit,
}

enum ShopType {
  retail,
  wholesale,
  dealer,
  superShop,
}

class OrderSummary {
  const OrderSummary({
    required this.date,
    required this.itemSummary,
    required this.amount,
  });

  final String date;
  final String itemSummary;
  final double amount;
}

class Shop {
  const Shop({
    required this.id,
    required this.name,
    required this.area,
    required this.subArea,
    required this.address,
    required this.phone,
    required this.visitStatus,
    required this.tag,
    required this.dueAmount,
    required this.invoiceCount,
    required this.lastOrderDays,
    required this.lastOrderDate,
    required this.monthlyAverage,
    required this.paymentSpeedDays,
    required this.openingBalance,
    required this.closingBalance,
    required this.gpsVerified,
    required this.recentOrders,
    required this.detailTags,
    required this.hasRecentOrder,
    required this.isPendingVisit,
    this.alternatePhone,
    this.type,
    this.registeredDate,
    this.lat,
    this.lng,
    this.bottomStatusLabel,
  });

  final String id;
  final String name;
  final String area;
  final String subArea;
  final String address;
  final String phone;
  final String? alternatePhone;
  final ShopType? type;
  final ShopVisitStatus visitStatus;
  final ShopTag tag;
  final double dueAmount;
  final int invoiceCount;
  final int lastOrderDays;
  final String lastOrderDate;
  final double monthlyAverage;
  final int paymentSpeedDays;
  final double openingBalance;
  final double closingBalance;
  final bool gpsVerified;
  final List<OrderSummary> recentOrders;
  final List<ShopTag> detailTags;
  final bool hasRecentOrder;
  final bool isPendingVisit;
  final DateTime? registeredDate;
  final double? lat;
  final double? lng;
  final String? bottomStatusLabel;
}

class ShopDraft {
  const ShopDraft({
    required this.name,
    required this.type,
    required this.phone,
    required this.area,
    required this.subArea,
    required this.address,
    required this.registeredDate,
    this.alternatePhone,
    this.lat,
    this.lng,
  });

  final String name;
  final ShopType type;
  final String phone;
  final String? alternatePhone;
  final String area;
  final String subArea;
  final String address;
  final DateTime registeredDate;
  final double? lat;
  final double? lng;
}

class ShopVerificationStatus {
  const ShopVerificationStatus({
    required this.duplicateCheck,
    required this.areaVerified,
    required this.gpsVerified,
  });

  final bool duplicateCheck;
  final bool areaVerified;
  final bool gpsVerified;
}

class ShopFilterCounts {
  const ShopFilterCounts({
    required this.all,
    required this.hasDue,
    required this.newOrder,
    required this.pendingVisit,
  });

  final int all;
  final int hasDue;
  final int newOrder;
  final int pendingVisit;
}

class Product {
  const Product({
    required this.sku,
    required this.name,
    required this.category,
    required this.price,
    required this.unitWeight,
    required this.isAiSuggested,
    this.imageAsset,
  });

  final String sku;
  final String name;
  final String category;
  final double price;
  final String unitWeight;
  final bool isAiSuggested;
  final String? imageAsset;
}

class CartLine {
  const CartLine({
    required this.sku,
    required this.quantity,
  });

  final String sku;
  final int quantity;
}

class ProductCategory {
  const ProductCategory({
    required this.id,
    required this.labelKey,
  });

  final String id;
  final String labelKey;
}
