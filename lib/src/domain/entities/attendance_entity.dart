class CheckInResult {
  const CheckInResult({
    required this.shopId,
    required this.checkedInAt,
    required this.distanceMeters,
  });

  final String shopId;
  final DateTime checkedInAt;
  final num distanceMeters;
}
