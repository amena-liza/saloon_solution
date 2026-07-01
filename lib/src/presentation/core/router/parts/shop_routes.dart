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
          Get.delete<CheckInController>(force: true);
        }
        Get.put(
          CheckInController(
            checkInResult: result,
            shopName: extra['shopName'] as String? ?? '',
            shopArea: extra['shopArea'] as String? ?? '',
            shopSubArea: extra['shopSubArea'] as String? ?? '',
            dueAmount: (extra['dueAmount'] as num?)?.toDouble() ?? 0,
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
        if (Get.isRegistered<OrderEntryController>()) {
          Get.delete<OrderEntryController>();
        }
        Get.put(
          OrderEntryController(
            productRepository: Get.find<ProductRepository>(),
            orderRepository: Get.find<OrderRepository>(),
            shopId: shopId,
            shopName: query['name'] ?? '',
            shopArea: query['area'] ?? '',
            shopSubArea: query['subArea'] ?? '',
          ),
        );
        return const MaterialPage(
          child: OrderEntryPage(),
        );
      },
    ),
    GoRoute(
      path: Routes.damageDeduction,
      name: Routes.damageDeduction,
      pageBuilder: (context, state) {
        final shopId = state.pathParameters['shopId']!;
        final extra = state.extra as Map<String, dynamic>? ?? {};
        if (Get.isRegistered<DamageDeductionController>()) {
          Get.delete<DamageDeductionController>();
        }
        Get.put(
          DamageDeductionController(
            damageRepository: Get.find<DamageRepository>(),
            shopId: shopId,
            shopName: extra['shopName'] as String? ?? '',
            dueAmount: (extra['dueAmount'] as num?)?.toDouble() ?? 0,
          ),
        );
        return const MaterialPage(child: DamageDeductionPage());
      },
    ),
    GoRoute(
      path: Routes.shopDamageEntry,
      name: Routes.shopDamageEntry,
      pageBuilder: (context, state) {
        final shopId = state.pathParameters['shopId']!;
        final extra = state.extra as Map<String, dynamic>? ?? {};
        if (Get.isRegistered<DamageEntryController>()) {
          Get.delete<DamageEntryController>();
        }
        Get.put(
          DamageEntryController(
            damageRepository: Get.find<DamageRepository>(),
            shopId: shopId,
            shopName: extra['shopName'] as String? ?? '',
            dueAmount: (extra['dueAmount'] as num?)?.toDouble() ?? 0,
            totalDamageAmount:
                (extra['totalDamageAmount'] as num?)?.toDouble() ?? 0,
            invoiceIds: (extra['invoiceIds'] as List<dynamic>?)
                    ?.map((e) => e.toString())
                    .toList() ??
                [],
          ),
        );
        return const MaterialPage(child: DamageEntryPage());
      },
    ),
    GoRoute(
      path: Routes.cartSummary,
      name: Routes.cartSummary,
      pageBuilder: (context, state) {
        final shopId = state.pathParameters['shopId']!;
        final query = state.uri.queryParameters;
        if (Get.isRegistered<CartSummaryController>()) {
          Get.delete<CartSummaryController>();
        }
        Get.put(
          CartSummaryController(
            orderRepository: Get.find<OrderRepository>(),
            shopId: shopId,
            shopName: query['name'] ?? '',
          ),
        );
        return const MaterialPage(child: CartSummaryPage());
      },
    ),
    GoRoute(
      path: Routes.orderSubmitConfirmation,
      name: Routes.orderSubmitConfirmation,
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>? ?? {};
        final order = extra['order'] as Order?;
        if (order == null) {
          return const MaterialPage(
            child: Scaffold(
              body: Center(child: Text('Order data missing')),
            ),
          );
        }
        if (Get.isRegistered<OrderSubmitController>()) {
          Get.delete<OrderSubmitController>();
        }
        Get.put(OrderSubmitController(order: order));
        return const MaterialPage(child: OrderSubmitConfirmationPage());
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
