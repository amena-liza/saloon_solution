import 'dart:ui';

import 'package:get/get.dart';

import '../../../../domain/use_cases/locale_use_case.dart';

class LocalizationController extends GetxController {
  final _locale = const Locale('bn').obs;

  Locale get locale => _locale.value;

  Future<void> changeLocale(Locale locale) async {
    await Get.find<SetCurrentLocaleUseCase>()(locale.languageCode);
    _locale.value = locale;
    await Get.updateLocale(locale);
  }

  Future<void> setCurrentLocal() async {
    final language = await Get.find<GetCurrentLocaleUseCase>()();
    _locale.value = Locale(language);
    await Get.updateLocale(_locale.value);
  }
}
