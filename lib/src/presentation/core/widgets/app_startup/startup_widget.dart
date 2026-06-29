import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../application_state/startup_controller/app_startup_controller.dart';
import 'startup_error_widget.dart';

class AppStartupWidget extends StatelessWidget {
  const AppStartupWidget({
    super.key,
    required this.loading,
    required this.loaded,
  });

  final Widget loading;
  final Widget loaded;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AppStartupController>();

    return Obx(() {
      if (controller.isLoading.value) {
        return loading;
      }

      if (controller.error.value != null) {
        return AppStartupErrorWidget(
          errorMessage: controller.error.value.toString(),
          onRetry: controller.startUp,
        );
      }

      return loaded;
    });
  }
}
