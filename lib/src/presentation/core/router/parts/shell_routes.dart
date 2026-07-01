part of '../router.dart';

StatefulShellRoute _shellRoutes() {
  return StatefulShellRoute.indexedStack(
    builder: (context, state, navigationShell) {
      return NavigationShell(statefulNavigationShell: navigationShell);
    },
    branches: [
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: Routes.home,
            name: Routes.home,
            pageBuilder: (context, state) {
              Get.find<SrHomeController>();
              return const MaterialPage(child: HomePage());
            },
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: Routes.shops,
            name: Routes.shops,
            pageBuilder: (context, state) {
              Get.find<ShopListController>();
              return const MaterialPage(child: ShopsPage());
            },
            routes: [
              GoRoute(
                path: 'add',
                name: Routes.addShop,
                pageBuilder: (context, state) {
                  Get.find<AddShopController>();
                  return const MaterialPage(child: AddShopPage());
                },
              ),
            ],
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: Routes.cash,
            name: Routes.cash,
            pageBuilder: (context, state) {
              return const MaterialPage(child: CashPlaceholderPage());
            },
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: Routes.report,
            name: Routes.report,
            pageBuilder: (context, state) {
              return const MaterialPage(child: ReportPlaceholderPage());
            },
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: Routes.profile,
            name: Routes.profile,
            pageBuilder: (context, state) {
              return const MaterialPage(child: ProfilePage());
            },
          ),
        ],
      ),
    ],
  );
}
