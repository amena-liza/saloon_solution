import 'package:get/get.dart';

import '../../../../domain/entities/home_entity.dart';
import '../../../../domain/repositories/attendance_repository.dart';
import '../../../../domain/repositories/home_repository.dart';

class SrHomeController extends GetxController {
  SrHomeController({
    required HomeRepository homeRepository,
    required AttendanceRepository attendanceRepository,
  })  : _homeRepository = homeRepository,
        _attendanceRepository = attendanceRepository;

  final HomeRepository _homeRepository;
  final AttendanceRepository _attendanceRepository;

  final isLoading = true.obs;
  final isCheckedIn = false.obs;
  final isCheckingIn = false.obs;
  final isSyncing = false.obs;
  final dashboard = Rxn<HomeDashboard>();
  final pendingSyncCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> reloadDashboard() => _load();

  Future<void> _load() async {
    isLoading.value = true;
    try {
      final results = await Future.wait([
        _homeRepository.fetchDashboard(),
        _attendanceRepository.isCheckedInToday(),
        _homeRepository.fetchPendingSyncCount(),
      ]);
      dashboard.value = results[0] as HomeDashboard;
      isCheckedIn.value = results[1] as bool;
      pendingSyncCount.value = results[2] as int;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> checkIn() async {
    if (isCheckingIn.value || isCheckedIn.value) return;

    isCheckingIn.value = true;
    try {
      await _attendanceRepository.checkInForDay();
      isCheckedIn.value = true;
    } finally {
      isCheckingIn.value = false;
    }
  }

  Future<void> syncPendingDrafts() async {
    if (isSyncing.value) return;

    isSyncing.value = true;
    try {
      await _homeRepository.syncPendingDrafts();
      pendingSyncCount.value = await _homeRepository.fetchPendingSyncCount();
    } finally {
      isSyncing.value = false;
    }
  }

  void onTerritoryTap() {
    // Territory switcher — stub until the feature exists.
  }

  void onStartRoute() {
    // Route navigation — stub until the feature exists.
  }

  void onVisitShop() {
    // Priority shop visit flow — stub until wired.
  }
}
