import 'package:get/get.dart';

import '../localization_controller/localization_controller.dart';

class AppStartupController extends GetxController {
  final isLoading = true.obs;
  final error = Rxn<Object>();
  final stackTrace = Rxn<StackTrace>();

  @override
  void onInit() {
    super.onInit();
    startUp();
  }

  Future<void> startUp() async {
    isLoading.value = true;
    error.value = null;
    stackTrace.value = null;

    try {
      await Get.find<LocalizationController>().setCurrentLocal();
      isLoading.value = false;
    } catch (e, st) {
      isLoading.value = false;
      error.value = e;
      stackTrace.value = st;
    }
  }
}
