import 'order_entity.dart';

class Invoice {
  const Invoice({
    required this.id,
    required this.shopId,
    required this.invoiceNo,
    required this.dateLabel,
    required this.daysAgo,
    required this.amount,
    required this.damagePercent,
    required this.paymentStatus,
  });

  final String id;
  final String shopId;
  final String invoiceNo;
  final String dateLabel;
  final int daysAgo;
  final double amount;
  final double damagePercent;
  final InvoicePaymentStatus paymentStatus;

  double get damageAmount => amount * damagePercent / 100;
}

class DamageEntry {
  const DamageEntry({
    required this.shopId,
    required this.invoiceIds,
    required this.totalDamageAmount,
    required this.reason,
    this.otherReasonText,
    this.proofImagePath,
    this.syncStatus = SyncStatus.pending,
  });

  final String shopId;
  final List<String> invoiceIds;
  final double totalDamageAmount;
  final DamageReason reason;
  final String? otherReasonText;
  final String? proofImagePath;
  final SyncStatus syncStatus;
}
