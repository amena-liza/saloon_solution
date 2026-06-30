import '../entities/attendance_entity.dart';

abstract class AttendanceRepository {
  Future<CheckInResult> checkIn(String shopId);
}
