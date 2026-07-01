import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/dependency_injection.dart';
import '../../../core/logger/log.dart';
import '../../../domain/entities/attendance_entity.dart';
import '../../../domain/entities/order_entity.dart';
import '../../../domain/repositories/attendance_repository.dart';
import '../../../domain/repositories/damage_repository.dart';
import '../../../domain/repositories/order_repository.dart';
import '../../../domain/repositories/product_repository.dart';
import '../../../domain/repositories/shop_repository.dart';
import '../../features/authentication/forgot_password/view/create_new_password_page.dart';
import '../../features/authentication/forgot_password/view/email_verification_page.dart';
import '../../features/authentication/forgot_password/view/reset_password_page.dart';
import '../../features/authentication/forgot_password/view/reset_password_success_page.dart';
import '../../features/authentication/login/view/login_page.dart';
import '../../features/authentication/registration/view/registration_page.dart';
import '../../features/cash/view/cash_placeholder_page.dart';
import '../../features/home/controllers/sr_home_controller.dart';
import '../../features/home/view/home_page.dart';
import '../../features/onboarding/view/onboarding_page.dart';
import '../../features/profile/view/profile_page.dart';
import '../../features/report/view/report_placeholder_page.dart';
import '../../features/shops/controllers/add_shop_controller.dart';
import '../../features/shops/controllers/cart_summary_controller.dart';
import '../../features/shops/controllers/check_in_controller.dart';
import '../../features/shops/controllers/damage_deduction_controller.dart';
import '../../features/shops/controllers/damage_entry_controller.dart';
import '../../features/shops/controllers/order_entry_controller.dart';
import '../../features/shops/controllers/order_submit_controller.dart';
import '../../features/shops/controllers/shop_details_controller.dart';
import '../../features/shops/controllers/shop_list_controller.dart';
import '../../features/shops/view/add_shop_page.dart';
import '../../features/shops/view/cart_summary_page.dart';
import '../../features/shops/view/cash_collection_placeholder_page.dart';
import '../../features/shops/view/check_in_page.dart';
import '../../features/shops/view/damage_deduction_page.dart';
import '../../features/shops/view/damage_entry_page.dart';
import '../../features/shops/view/damage_entry_placeholder_page.dart';
import '../../features/shops/view/order_entry_page.dart';
import '../../features/shops/view/order_submit_confirmation_page.dart';
import '../../features/shops/view/shop_detail_page.dart';
import '../../features/shops/view/shops_page.dart';
import '../../features/splash/view/splash_page.dart';
import '../widgets/navigation_shell.dart';
import 'router_state/router_state_controller.dart';
import 'routes.dart';

part 'parts/authentication_routes.dart';
part 'parts/on_boarding_routes.dart';
part 'parts/shell_routes.dart';
part 'parts/shop_routes.dart';

late final GoRouter appRouter;

GoRouter createAppRouter() {
  final routerState = Get.find<RouterStateController>();

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    debugLogDiagnostics: true,
    refreshListenable: routerState.listenable,
    initialLocation: Routes.splash,
    redirect: (context, state) {
      Log.info('Redirecting to ${state.uri}');
      if ([Routes.splash].contains(state.uri.path)) {
        return routerState.listenable.value;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: Routes.splash,
        name: Routes.splash,
        pageBuilder: (context, state) {
          return const NoTransitionPage(child: SplashPage());
        },
      ),
      ..._onboardingRoutes(),
      ..._authenticationRoutes(),
      _shellRoutes(),
      ..._shopRoutes(),
    ],
  );
}
