import 'dart:math';

import '../../domain/entities/attendance_entity.dart';
import '../../domain/repositories/attendance_repository.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  AttendanceRepositoryImpl({Random? random}) : _random = random ?? Random();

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
}
