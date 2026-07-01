enum SyncStatus {
  pending,
  syncing,
  synced,
  failed,
}

enum InvoicePaymentStatus {
  unpaid,
  paid,
}

enum InvoiceFilterTab {
  unpaid,
  paid,
  all,
}

enum DamageReason {
  transportDamage,
  expiredProduct,
  packagingIssue,
  other,
}

class CartLine {
  const CartLine({
    required this.sku,
    required this.productName,
    required this.unitPrice,
    required this.quantity,
    this.packCount,
    this.unitsPerPackage,
  });

  final String sku;
  final String productName;
  final double unitPrice;
  final int quantity;
  final int? packCount;
  final int? unitsPerPackage;

  bool get isPackaged => packCount != null && unitsPerPackage != null;

  int get effectiveQuantity =>
      isPackaged ? packCount! * unitsPerPackage! : quantity;

  double get lineTotal {
    if (isPackaged) {
      return packCount! * unitsPerPackage! * unitPrice;
    }
    return quantity * unitPrice;
  }

  CartLine copyWith({
    int? quantity,
    int? packCount,
  }) {
    return CartLine(
      sku: sku,
      productName: productName,
      unitPrice: unitPrice,
      quantity: quantity ?? this.quantity,
      packCount: packCount ?? this.packCount,
      unitsPerPackage: unitsPerPackage,
    );
  }
}

class CartSummaryData {
  const CartSummaryData({
    required this.lines,
    required this.subtotal,
    required this.discountPercent,
    required this.discountAmount,
    required this.total,
  });

  final List<CartLine> lines;
  final double subtotal;
  final double discountPercent;
  final double discountAmount;
  final double total;
}

class Order {
  const Order({
    required this.id,
    required this.shopId,
    required this.shopName,
    required this.lines,
    required this.subtotal,
    required this.discountPercent,
    required this.discountAmount,
    required this.total,
    required this.isDraft,
    required this.erpSyncStatus,
    required this.submittedAt,
  });

  final String id;
  final String shopId;
  final String shopName;
  final List<CartLine> lines;
  final double subtotal;
  final double discountPercent;
  final double discountAmount;
  final double total;
  final bool isDraft;
  final SyncStatus erpSyncStatus;
  final DateTime submittedAt;
}
