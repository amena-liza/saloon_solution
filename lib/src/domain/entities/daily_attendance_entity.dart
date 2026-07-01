class DailyCheckInResult {
  const DailyCheckInResult({
    required this.checkedInAt,
    this.latitude,
    this.longitude,
    required this.locationUnavailable,
  });

  final DateTime checkedInAt;
  final double? latitude;
  final double? longitude;
  final bool locationUnavailable;
}
