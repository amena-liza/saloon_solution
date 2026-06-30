import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../core/application_state/localization_controller/localization_controller.dart';
import '../../../core/router/router_state/router_state_controller.dart';
import '../../../../domain/use_cases/router_use_case.dart';

class SplashController extends GetxController {
  static const _minimumSplashDuration = Duration(milliseconds: 1800);

  final isReady = false.obs;

  @override
  void onInit() {
    super.onInit();
    _runSplash();
  }

  Future<void> _runSplash() async {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);

    await Future.wait([
      _runStartup(),
      Future<void>.delayed(_minimumSplashDuration),
    ]);

    isReady.value = true;
    _restoreSystemUi();
    _navigateFromSplash();
  }

  Future<void> _runStartup() async {
    await Get.find<LocalizationController>().setCurrentLocal();
    // Local database initialization will plug in here during sync work.
    Get.find<GetUserLoginStatusUseCase>().call();
  }

  void _navigateFromSplash() {
    Get.find<RouterStateController>().completeSplash();
  }

  void _restoreSystemUi() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }

  @override
  void onClose() {
    _restoreSystemUi();
    super.onClose();
  }
}
