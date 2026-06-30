import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../../domain/use_cases/router_use_case.dart';
import '../routes.dart';

class RouterStateController extends GetxController {
  final _route = RxnString(Routes.splash);
  late final ValueNotifier<String?> listenable;

  String? get value => _route.value;

  set value(String? route) => _route.value = route;

  @override
  void onInit() {
    super.onInit();
    listenable = ValueNotifier(_route.value);
    ever(_route, (route) {
      if (listenable.value != route) {
        listenable.value = route;
      }
    });
  }

  void completeSplash() {
    final isLoggedIn = Get.find<GetUserLoginStatusUseCase>().call();
    // final isLoggedIn = true;
    value = isLoggedIn ? Routes.home : Routes.login;
  }

  @override
  void onClose() {
    listenable.dispose();
    super.onClose();
  }
}
