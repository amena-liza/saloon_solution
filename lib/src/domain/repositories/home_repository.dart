import '../entities/home_entity.dart';

abstract class HomeRepository {
  Future<HomeDashboard> fetchDashboard();
  Future<int> fetchPendingSyncCount();
  Future<void> syncPendingDrafts();
}
