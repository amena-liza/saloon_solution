class SrProfile {
  const SrProfile({
    required this.displayName,
    required this.srId,
    required this.area,
  });

  final String displayName;
  final String srId;
  final String area;
}

class CashBalance {
  const CashBalance({
    required this.current,
    required this.limit,
  });

  final double current;
  final double limit;

  double get remaining => (limit - current).clamp(0, limit);

  double get progressFraction =>
      limit > 0 ? (current / limit).clamp(0.0, 1.0) : 0;
}

class YesterdayStats {
  const YesterdayStats({
    required this.totalOrders,
    required this.shopVisits,
    required this.cashCollection,
    required this.cashTarget,
    required this.referenceDate,
  });

  final int totalOrders;
  final int shopVisits;
  final double cashCollection;
  final double cashTarget;
  final DateTime referenceDate;
}

class AiInsight {
  const AiInsight({required this.messageKey});

  final String messageKey;
}

enum RouteStopStatus { completed, current, upcoming, end }

class RouteStop {
  const RouteStop({
    required this.name,
    required this.status,
    this.stepNumber,
  });

  final String name;
  final RouteStopStatus status;
  final int? stepNumber;
}

class OptimizedRoute {
  const OptimizedRoute({
    required this.area,
    required this.distanceSavedKm,
    required this.hoursRemaining,
    required this.stops,
  });

  final String area;
  final double distanceSavedKm;
  final int hoursRemaining;
  final List<RouteStop> stops;
}

class PriorityShop {
  const PriorityShop({
    required this.id,
    required this.name,
    required this.dueAmount,
    required this.address,
  });

  final String id;
  final String name;
  final double dueAmount;
  final String address;
}

class HomeDashboard {
  const HomeDashboard({
    required this.profile,
    required this.territory,
    required this.cashBalance,
    required this.yesterdayStats,
    required this.aiInsight,
    required this.route,
    required this.priorityShops,
    required this.pendingSyncCount,
  });

  final SrProfile profile;
  final String territory;
  final CashBalance cashBalance;
  final YesterdayStats yesterdayStats;
  final AiInsight aiInsight;
  final OptimizedRoute route;
  final List<PriorityShop> priorityShops;
  final int pendingSyncCount;
}
