part of '../router.dart';

List<GoRoute> _shopRoutes() {
  return [
    GoRoute(
      path: Routes.shopDetail,
      name: Routes.shopDetail,
      pageBuilder: (context, state) {
        final shopId = state.pathParameters['shopId']!;
        Get.lazyPut(
          () => ShopDetailsController(
            shopRepository: Get.find<ShopRepository>(),
            attendanceRepository: Get.find<AttendanceRepository>(),
            shopId: shopId,
          ),
          tag: shopId,
        );
        return MaterialPage(
          child: ShopDetailPage(shopId: shopId),
        );
      },
    ),
    GoRoute(
      path: Routes.checkIn,
      name: Routes.checkIn,
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>? ?? {};
        final result = extra['result'] as CheckInResult?;
        if (result == null) {
          return const MaterialPage(
            child: Scaffold(
              body: Center(child: Text('Check-in data missing')),
            ),
          );
        }
        if (Get.isRegistered<CheckInController>()) {
          Get.delete<CheckInController>();
        }
        Get.put(
          CheckInController(
            checkInResult: result,
            shopName: extra['shopName'] as String? ?? '',
            shopArea: extra['shopArea'] as String? ?? '',
            shopSubArea: extra['shopSubArea'] as String? ?? '',
          ),
        );
        return const MaterialPage(child: CheckInPage());
      },
    ),
    GoRoute(
      path: Routes.orderEntry,
      name: Routes.orderEntry,
      pageBuilder: (context, state) {
        final shopId = state.pathParameters['shopId']!;
        final query = state.uri.queryParameters;
        Get.lazyPut(
          () => OrderEntryController(
            productRepository: Get.find<ProductRepository>(),
            shopId: shopId,
            shopName: query['name'] ?? '',
            shopArea: query['area'] ?? '',
            shopSubArea: query['subArea'] ?? '',
          ),
        );
        Get.find<OrderEntryController>();
        return const MaterialPage(
          child: OrderEntryPage(),
        );
      },
    ),
    GoRoute(
      path: Routes.cashCollection,
      name: Routes.cashCollection,
      pageBuilder: (context, state) {
        return const MaterialPage(child: CashCollectionPlaceholderPage());
      },
    ),
    GoRoute(
      path: Routes.damageEntry,
      name: Routes.damageEntry,
      pageBuilder: (context, state) {
        return const MaterialPage(child: DamageEntryPlaceholderPage());
      },
    ),
  ];
}
