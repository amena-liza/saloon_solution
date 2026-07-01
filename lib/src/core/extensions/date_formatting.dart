import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension DateFormatting on BuildContext {
  String formatWeekdayDate(DateTime date) {
    final locale = Localizations.localeOf(this);
    final localeName = locale.languageCode == 'bn' ? 'bn_BD' : locale.toString();
    return DateFormat('EEEE, d MMMM', localeName).format(date);
  }

  String formatTodayChip(DateTime date) {
    final locale = Localizations.localeOf(this);
    final localeName = locale.languageCode == 'bn' ? 'bn_BD' : locale.toString();
    return DateFormat('EEEE, d MMMM', localeName).format(date);
  }

  String formatPercent(double fraction) {
    final localeCode = Localizations.localeOf(this).languageCode;
    return NumberFormat.percentPattern(localeCode).format(fraction);
  }
}
