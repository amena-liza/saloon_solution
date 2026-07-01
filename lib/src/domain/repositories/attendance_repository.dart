import '../entities/attendance_entity.dart';
import '../entities/daily_attendance_entity.dart';

abstract class AttendanceRepository {
  Future<CheckInResult> checkIn(String shopId);

  Future<bool> isCheckedInToday();

  Future<DailyCheckInResult> checkInForDay();
}
