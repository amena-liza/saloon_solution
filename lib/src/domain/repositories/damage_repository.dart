import '../entities/damage_entity.dart';
import '../entities/order_entity.dart';

abstract class DamageRepository {
  Future<List<Invoice>> getInvoices(
    String shopId, {
    InvoiceFilterTab filter = InvoiceFilterTab.unpaid,
  });

  Future<bool> submitDamageEntry(DamageEntry entry);
}
