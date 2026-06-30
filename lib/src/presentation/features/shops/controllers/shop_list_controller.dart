import 'package:get/get.dart';

import '../../../../domain/entities/shop_entity.dart';
import '../../../../domain/repositories/shop_repository.dart';

class ShopListController extends GetxController {
  ShopListController({required ShopRepository shopRepository})
      : _shopRepository = shopRepository;

  final ShopRepository _shopRepository;

  final isLoading = true.obs;
  final searchQuery = ''.obs;
  final selectedFilter = ShopListFilter.all.obs;
  final shops = <Shop>[].obs;
  final filterCounts = Rxn<ShopFilterCounts>();

  @override
  void onInit() {
    super.onInit();
    loadShops();
  }

  Future<void> loadShops() async {
    isLoading.value = true;
    try {
      final counts = await _shopRepository.getFilterCounts();
      filterCounts.value = counts;
      await _applySearchAndFilter();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> onSearchChanged(String query) async {
    searchQuery.value = query;
    await _applySearchAndFilter();
  }

  Future<void> onFilterSelected(ShopListFilter filter) async {
    selectedFilter.value = filter;
    await _applySearchAndFilter();
  }

  Future<void> refreshAfterAdd() async {
    final counts = await _shopRepository.getFilterCounts();
    filterCounts.value = counts;
    await _applySearchAndFilter();
  }

  Future<void> _applySearchAndFilter() async {
    List<Shop> result;
    if (searchQuery.value.trim().isEmpty) {
      result = await _shopRepository.getShops(filter: selectedFilter.value);
    } else {
      final searched = await _shopRepository.searchShops(searchQuery.value);
      result = _filterLocally(searched, selectedFilter.value);
    }
    shops.assignAll(result);
  }

  List<Shop> _filterLocally(List<Shop> items, ShopListFilter filter) {
    return switch (filter) {
      ShopListFilter.all => items,
      ShopListFilter.hasDue => items.where((s) => s.dueAmount > 0).toList(),
      ShopListFilter.newOrder =>
        items.where((s) => s.hasRecentOrder).toList(),
      ShopListFilter.pendingVisit =>
        items.where((s) => s.isPendingVisit).toList(),
    };
  }

  int get displayedCount => shops.length;
}
