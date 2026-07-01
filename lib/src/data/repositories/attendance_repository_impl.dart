import 'dart:math';

import '../../domain/entities/attendance_entity.dart';
import '../../domain/entities/daily_attendance_entity.dart';
import '../../domain/repositories/attendance_repository.dart';
import '../services/cache/cache_service.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  AttendanceRepositoryImpl({
    required CacheService cacheService,
    Random? random,
  })  : _cacheService = cacheService,
        _random = random ?? Random();

  final CacheService _cacheService;
  final Random _random;

  @override
  Future<CheckInResult> checkIn(String shopId) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final distance = 5 + _random.nextInt(46);
    return CheckInResult(
      shopId: shopId,
      checkedInAt: DateTime.now(),
      distanceMeters: distance,
    );
  }

  @override
  Future<bool> isCheckedInToday() async {
    final stored = _cacheService.get<String>(CacheKey.dailyCheckInDate);
    if (stored == null) return false;
    return stored == _todayKey;
  }

  @override
  Future<DailyCheckInResult> checkInForDay() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));

    // GPS is optional — check-in must not be blocked when unavailable.
    const locationUnavailable = true;

    final result = DailyCheckInResult(
      checkedInAt: DateTime.now(),
      locationUnavailable: locationUnavailable,
    );

    await _cacheService.save(CacheKey.dailyCheckInDate, _todayKey);
    return result;
  }

  String get _todayKey {
    final now = DateTime.now();
    return '${now.year}-${now.month}-${now.day}';
  }
}
