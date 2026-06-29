import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../core/application_state/logout_controller/logout_controller.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/loading_indicator.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final LogoutController _logoutController;
  late final Worker _logoutSuccessWorker;
  late final Worker _logoutErrorWorker;

  @override
  void initState() {
    super.initState();
    _logoutController = Get.find<LogoutController>();
    _logoutSuccessWorker = ever(_logoutController.success, _onLogoutSuccess);
    _logoutErrorWorker = ever(_logoutController.error, _onLogoutError);
  }

  void _onLogoutSuccess(bool? success) {
    if (success == true) {
      context.pushReplacementNamed(Routes.login);
    }
  }

  void _onLogoutError(Object? error) {
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    }
  }

  @override
  void dispose() {
    _logoutSuccessWorker.dispose();
    _logoutErrorWorker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(context.padding.p16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(context.locale.home),
            Gap(context.spacing.s16),
            Obx(
              () => FilledButton(
                onPressed: _logoutController.logout,
                child: _logoutController.isLoading.value
                    ? const LoadingIndicator()
                    : Text(context.locale.logout),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
