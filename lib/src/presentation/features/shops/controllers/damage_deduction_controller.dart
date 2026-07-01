import 'package:get/get.dart';

import '../../../../domain/entities/damage_entity.dart';
import '../../../../domain/entities/order_entity.dart';
import '../../../../domain/repositories/damage_repository.dart';

class DamageDeductionController extends GetxController {
  DamageDeductionController({
    required DamageRepository damageRepository,
    required this.shopId,
    required this.shopName,
    required this.dueAmount,
  }) : _damageRepository = damageRepository;

  final DamageRepository _damageRepository;
  final String shopId;
  final String shopName;
  final double dueAmount;

  final isLoading = true.obs;
  final invoices = <Invoice>[].obs;
  final selectedFilter = InvoiceFilterTab.unpaid.obs;
  final selectedInvoiceIds = <String>{}.obs;

  double get totalDamageAmount {
    return invoices
        .where((inv) => selectedInvoiceIds.contains(inv.id))
        .fold<double>(0, (sum, inv) => sum + inv.damageAmount);
  }

  List<String> get selectedIds => selectedInvoiceIds.toList();

  @override
  void onInit() {
    super.onInit();
    loadInvoices();
  }

  Future<void> loadInvoices() async {
    isLoading.value = true;
    try {
      invoices.assignAll(
        await _damageRepository.getInvoices(
          shopId,
          filter: selectedFilter.value,
        ),
      );
      selectedInvoiceIds.removeWhere(
        (id) => !invoices.any((inv) => inv.id == id),
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> onFilterChanged(InvoiceFilterTab filter) async {
    selectedFilter.value = filter;
    await loadInvoices();
  }

  void toggleInvoice(String invoiceId) {
    if (selectedInvoiceIds.contains(invoiceId)) {
      selectedInvoiceIds.remove(invoiceId);
    } else {
      selectedInvoiceIds.add(invoiceId);
    }
    selectedInvoiceIds.refresh();
  }
}
