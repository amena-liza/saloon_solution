import 'package:get/get.dart';

import '../../../../../core/base/result.dart';
import '../../../../../domain/use_cases/authentication_use_case.dart';

enum LoginStatus { idle, loading, success, error }

class LoginController extends GetxController {
  final status = LoginStatus.idle.obs;
  final errorMessage = Rxn<Object>();
  Result? result;

  Future<void> login({
    required String email,
    required String password,
    bool? shouldRemember,
  }) async {
    if (status.value == LoginStatus.loading) return;

    status.value = LoginStatus.loading;
    errorMessage.value = null;
    result = null;

    final loginResult = await Get.find<LoginUseCase>().call(
      email: email,
      password: password,
      shouldRemember: shouldRemember,
    );

    switch (loginResult) {
      case Success():
        result = loginResult;
        status.value = LoginStatus.success;
      case Error(:final error):
        errorMessage.value = error;
        status.value = LoginStatus.error;
      default:
        errorMessage.value = 'Something went wrong';
        status.value = LoginStatus.error;
    }
  }
}
