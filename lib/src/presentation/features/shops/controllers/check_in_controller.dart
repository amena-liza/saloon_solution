import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../../core/extensions/currency_formatting.dart';
import '../../../../domain/entities/attendance_entity.dart';

class CheckInController extends GetxController {
  CheckInController({
    required this.checkInResult,
    required this.shopName,
    required this.shopArea,
    required this.shopSubArea,
    required this.dueAmount,
  });

  final CheckInResult checkInResult;
  final String shopName;
  final String shopArea;
  final String shopSubArea;
  final double dueAmount;

  String formatCheckedInTime(BuildContext context) {
    final localeCode = Localizations.localeOf(context).languageCode;
    final formatter = DateFormat('h:mm', localeCode);
    final time = formatter.format(checkInResult.checkedInAt);
    return context.locale.checkInTime(time);
  }

  String formatDistance(BuildContext context) {
    return context.locale.checkInDistance(
      context.formatCount(checkInResult.distanceMeters),
    );
  }
}
