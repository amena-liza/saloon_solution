import '../../domain/entities/damage_entity.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/repositories/damage_repository.dart';

class DamageRepositoryImpl implements DamageRepository {
  DamageRepositoryImpl();

  static final List<Invoice> _invoices = [
    const Invoice(
      id: 'inv-001',
      shopId: 'shop-001',
      invoiceNo: 'INV-2026-0284',
      dateLabel: '১৭ জুন ২০২৬',
      daysAgo: 8,
      amount: 8950,
      damagePercent: 2,
      paymentStatus: InvoicePaymentStatus.unpaid,
    ),
    const Invoice(
      id: 'inv-002',
      shopId: 'shop-001',
      invoiceNo: 'INV-2026-0271',
      dateLabel: '১০ জুন ২০২৬',
      daysAgo: 15,
      amount: 12400,
      damagePercent: 3,
      paymentStatus: InvoicePaymentStatus.unpaid,
    ),
    const Invoice(
      id: 'inv-003',
      shopId: 'shop-001',
      invoiceNo: 'INV-2026-0255',
      dateLabel: '২৮ মে ২০২৬',
      daysAgo: 28,
      amount: 5600,
      damagePercent: 1.5,
      paymentStatus: InvoicePaymentStatus.unpaid,
    ),
    const Invoice(
      id: 'inv-004',
      shopId: 'shop-001',
      invoiceNo: 'INV-2026-0240',
      dateLabel: '১৫ মে ২০২৬',
      daysAgo: 41,
      amount: 18200,
      damagePercent: 2.5,
      paymentStatus: InvoicePaymentStatus.unpaid,
    ),
    const Invoice(
      id: 'inv-005',
      shopId: 'shop-001',
      invoiceNo: 'INV-2026-0198',
      dateLabel: '২০ এপ্রিল ২০২৬',
      daysAgo: 66,
      amount: 7300,
      damagePercent: 2,
      paymentStatus: InvoicePaymentStatus.paid,
    ),
    const Invoice(
      id: 'inv-006',
      shopId: 'shop-006',
      invoiceNo: 'INV-2026-0301',
      dateLabel: '২০ জুন ২০২৬',
      daysAgo: 5,
      amount: 15000,
      damagePercent: 2,
      paymentStatus: InvoicePaymentStatus.unpaid,
    ),
  ];

  final List<DamageEntry> _entries = [];

  @override
  Future<List<Invoice>> getInvoices(
    String shopId, {
    InvoiceFilterTab filter = InvoiceFilterTab.unpaid,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    final shopInvoices =
        _invoices.where((inv) => inv.shopId == shopId).toList();
    return switch (filter) {
      InvoiceFilterTab.unpaid => shopInvoices
          .where((i) => i.paymentStatus == InvoicePaymentStatus.unpaid)
          .toList(),
      InvoiceFilterTab.paid => shopInvoices
          .where((i) => i.paymentStatus == InvoicePaymentStatus.paid)
          .toList(),
      InvoiceFilterTab.all => shopInvoices,
    };
  }

  @override
  Future<bool> submitDamageEntry(DamageEntry entry) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    _entries.add(entry);
    return true;
  }
}
