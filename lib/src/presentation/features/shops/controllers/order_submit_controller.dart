import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../../core/extensions/currency_formatting.dart';
import '../../../../domain/entities/order_entity.dart';

class OrderSubmitController extends GetxController {
  OrderSubmitController({required this.order});

  final Order order;

  String formatSubmittedDate(BuildContext context) {
    final localeCode = Localizations.localeOf(context).languageCode;
    final dateFormatter = DateFormat('d MMMM yyyy', localeCode);
    final timeFormatter = DateFormat('h:mm a', localeCode);
    final date = dateFormatter.format(order.submittedAt);
    final time = timeFormatter.format(order.submittedAt);
    return '$date • $time';
  }

  String syncStatusLabel(BuildContext context) {
    return context.locale.syncStatusLabel(order.erpSyncStatus);
  }
}
