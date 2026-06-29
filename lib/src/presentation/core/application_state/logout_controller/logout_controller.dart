import 'package:get/get.dart';

import '../../../../domain/use_cases/authentication_use_case.dart';
import '../../../../domain/use_cases/reset_repository_use_case.dart';

class LogoutController extends GetxController {
  final isLoading = false.obs;
  final error = Rxn<Object>();
  final success = Rxn<bool>();

  Future<void> logout() async {
    if (isLoading.value) return;

    isLoading.value = true;
    error.value = null;
    success.value = null;

    // Intentional simulated delay to show loading indicator
    await Future.delayed(const Duration(seconds: 1));

    try {
      await Get.find<LogoutUseCase>().call();
      Get.find<ResetRepositoryUseCase>().call();
      success.value = true;
    } catch (e) {
      error.value = e;
    } finally {
      isLoading.value = false;
    }
  }
}
