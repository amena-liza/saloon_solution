import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../../domain/use_cases/router_use_case.dart';
import '../../application_state/startup_controller/app_startup_controller.dart';
import '../routes.dart';

class RouterStateController extends GetxController {
  final _route = RxnString(Routes.initial);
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

    final startupController = Get.find<AppStartupController>();
    ever(startupController.isLoading, (loading) {
      if (!loading && startupController.error.value == null) {
        decideNextRoute();
      }
    });
  }

  void decideNextRoute() {
    final isOnboarded = Get.find<GetOnboardingStatusUseCase>().call();
    final isLoggedIn = Get.find<GetUserLoginStatusUseCase>().call();

    if (value == Routes.initial) {
      value = Routes.splash;
      Timer(const Duration(milliseconds: 500), decideNextRoute);
      return;
    }

    if (!isOnboarded) {
      value = Routes.onboarding;
      Get.find<MarkOnboardingCompletedUseCase>().call();
      return;
    }

    value = isLoggedIn ? Routes.home : Routes.login;
  }

  @override
  void onClose() {
    listenable.dispose();
    super.onClose();
  }
}
