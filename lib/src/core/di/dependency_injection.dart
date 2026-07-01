import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/repositories/attendance_repository_impl.dart';
import '../../data/repositories/authentication_repository_impl.dart';
import '../../data/repositories/home_repository_impl.dart';
import '../../data/repositories/locale_repository_impl.dart';
import '../../data/repositories/damage_repository_impl.dart';
import '../../data/repositories/order_repository_impl.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../data/repositories/router_repository_impl.dart';
import '../../data/repositories/shop_repository_impl.dart';
import '../../data/services/cache/cache_service.dart';
import '../../data/services/network/endpoints.dart';
import '../../data/services/network/interceptor/token_manager.dart';
import '../../data/services/network/rest_client.dart';
import '../../domain/repositories/attendance_repository.dart';
import '../../domain/repositories/authentication_repository.dart';
import '../../domain/repositories/home_repository.dart';
import '../../domain/repositories/locale_repository.dart';
import '../../domain/repositories/damage_repository.dart';
import '../../domain/repositories/order_repository.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/repositories/router_repository.dart';
import '../../domain/repositories/shop_repository.dart';
import '../../domain/use_cases/authentication_use_case.dart';
import '../../domain/use_cases/locale_use_case.dart';
import '../../domain/use_cases/reset_repository_use_case.dart';
import '../../domain/use_cases/router_use_case.dart';
import '../../presentation/core/application_state/localization_controller/localization_controller.dart';
import '../../presentation/core/application_state/logout_controller/logout_controller.dart';
import '../../presentation/core/application_state/startup_controller/app_startup_controller.dart';
import '../../presentation/core/router/router_state/router_state_controller.dart';
import '../../presentation/features/authentication/login/controllers/login_controller.dart';
import '../../presentation/features/home/controllers/sr_home_controller.dart';
import '../../presentation/features/shops/controllers/add_shop_controller.dart';
import '../../presentation/features/shops/controllers/shop_list_controller.dart';
import '../../presentation/features/splash/controllers/splash_controller.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'Root');

abstract final class DependencyInjection {
  static Future<void> init() async {
    await _registerExternals();
    _registerServices();
    registerRepositories();
    _registerUseCases();
    _registerControllers();
  }

  static Future<void> _registerExternals() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    Get.put<SharedPreferences>(sharedPreferences, permanent: true);
  }

  static void _registerServices() {
    final cacheService = SharedPreferencesService(
      Get.find<SharedPreferences>(),
    );
    Get.put<CacheService>(cacheService, permanent: true);

    final dio = _createDio(cacheService);
    Get.put<Dio>(dio, permanent: true);
    Get.put<RestClient>(RestClient(dio), permanent: true);
  }

  static Dio _createDio(CacheService cacheService) {
    final dio = Dio();

    dio.interceptors.addAll([
      TokenManager(
        baseUrl: Endpoints.base,
        refreshTokenEndpoint: Endpoints.refreshToken,
        cacheService: cacheService,
        navigatorKey: rootNavigatorKey,
        dio: Dio(
          BaseOptions(
            baseUrl: Endpoints.base,
            connectTimeout: const Duration(seconds: 5),
            receiveTimeout: const Duration(seconds: 3),
          ),
        ),
      ),
      if (kDebugMode) PrettyDioLogger(requestHeader: true, requestBody: true),
    ]);

    dio.options.headers['Content-Type'] = 'application/json';

    return dio;
  }

  static void registerRepositories() {
    Get.put<AuthenticationRepository>(
      AuthenticationRepositoryImpl(
        local: Get.find<CacheService>(),
      ),
      permanent: true,
    );
    Get.put<RouterRepository>(
      RouterRepositoryImpl(cacheService: Get.find<CacheService>()),
      permanent: true,
    );
    Get.put<LocaleRepository>(
      LocaleRepositoryImpl(Get.find<CacheService>()),
      permanent: true,
    );
    Get.put<ShopRepository>(
      ShopRepositoryImpl(),
      permanent: true,
    );
    Get.put<AttendanceRepository>(
      AttendanceRepositoryImpl(cacheService: Get.find<CacheService>()),
      permanent: true,
    );
    Get.put<HomeRepository>(
      HomeRepositoryImpl(),
      permanent: true,
    );
    Get.put<ProductRepository>(
      const ProductRepositoryImpl(),
      permanent: true,
    );
    Get.put<DamageRepository>(
      DamageRepositoryImpl(),
      permanent: true,
    );
    Get.put<OrderRepository>(
      OrderRepositoryImpl(Get.find<ProductRepository>()),
      permanent: true,
    );
  }

  static void _registerUseCases() {
    Get.put(
      LoginUseCase(Get.find<AuthenticationRepository>()),
      permanent: true,
    );
    Get.put(
      LogoutUseCase(Get.find<AuthenticationRepository>()),
      permanent: true,
    );
    Get.put(
      GetCurrentLocaleUseCase(Get.find<LocaleRepository>()),
      permanent: true,
    );
    Get.put(
      SetCurrentLocaleUseCase(Get.find<LocaleRepository>()),
      permanent: true,
    );
    Get.put(const ResetRepositoryUseCase(), permanent: true);
    Get.put(
      GetOnboardingStatusUseCase(Get.find<RouterRepository>()),
      permanent: true,
    );
    Get.put(
      GetUserLoginStatusUseCase(Get.find<RouterRepository>()),
      permanent: true,
    );
    Get.put(
      MarkOnboardingCompletedUseCase(Get.find<RouterRepository>()),
      permanent: true,
    );
  }

  static void _registerControllers() {
    Get.put(LocalizationController(), permanent: true);
    Get.put(AppStartupController(), permanent: true);
    Get.put(RouterStateController(), permanent: true);
    Get.put(SplashController(), permanent: true);
    Get.lazyPut(LoginController.new);
    Get.lazyPut(LogoutController.new);
    Get.lazyPut(
      () => ShopListController(shopRepository: Get.find<ShopRepository>()),
    );
    Get.lazyPut(
      () => SrHomeController(
        homeRepository: Get.find<HomeRepository>(),
        attendanceRepository: Get.find<AttendanceRepository>(),
      ),
    );
    Get.lazyPut(
      () => AddShopController(shopRepository: Get.find<ShopRepository>()),
    );
  }
}
