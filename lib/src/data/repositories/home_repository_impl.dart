import '../../domain/entities/home_entity.dart';
import '../../domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  int _pendingSyncCount = 2;

  static const _territory = 'বগুড়া দক্ষিণ - জোন ৯';

  @override
  Future<HomeDashboard> fetchDashboard() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));

    return HomeDashboard(
      profile: const SrProfile(
        displayName: 'সেলস রিপ্রেজেন্টেটিভ',
        srId: 'SR 7702',
        area: _territory,
      ),
      territory: _territory,
      cashBalance: const CashBalance(current: 42000, limit: 50000),
      yesterdayStats: YesterdayStats(
        totalOrders: 10,
        shopVisits: 25,
        cashCollection: 61000,
        cashTarget: 20000,
        referenceDate: DateTime.now().subtract(const Duration(days: 1)),
      ),
      aiInsight: const AiInsight(messageKey: 'homeAiInsightBody'),
      route: const OptimizedRoute(
        area: 'বগুড়া সদর',
        distanceSavedKm: 4.2,
        hoursRemaining: 3,
        stops: [
          RouteStop(name: 'সুমন এন্টারপ্রাইজ', status: RouteStopStatus.completed),
          RouteStop(name: 'আল মদিনা স্টোর', status: RouteStopStatus.completed),
          RouteStop(
            name: 'ভাই ভাই স্টোর',
            status: RouteStopStatus.current,
            stepNumber: 1,
          ),
          RouteStop(
            name: 'নিউ মার্কেট',
            status: RouteStopStatus.upcoming,
            stepNumber: 2,
          ),
          RouteStop(
            name: 'সিটি মার্ট',
            status: RouteStopStatus.upcoming,
            stepNumber: 3,
          ),
          RouteStop(
            name: 'রহমান ট্রেডার্স',
            status: RouteStopStatus.upcoming,
            stepNumber: 4,
          ),
          RouteStop(name: '', status: RouteStopStatus.end),
        ],
      ),
      priorityShops: const [
        PriorityShop(
          id: 'shop-1',
          name: 'ভাই ভাই স্টোর',
          dueAmount: 1500,
          address: 'সিটি টাউন রোড, বগুড়া',
        ),
        PriorityShop(
          id: 'shop-2',
          name: 'আল মদিনা স্টোর',
          dueAmount: 3200,
          address: 'রানীবাজার, বগুড়া',
        ),
      ],
      pendingSyncCount: _pendingSyncCount,
    );
  }

  @override
  Future<int> fetchPendingSyncCount() async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    return _pendingSyncCount;
  }

  @override
  Future<void> syncPendingDrafts() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    _pendingSyncCount = 0;
  }
}
