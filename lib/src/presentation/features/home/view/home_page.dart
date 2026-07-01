import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/app_localization.dart';
import '../../../core/application_state/logout_controller/logout_controller.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../controllers/sr_home_controller.dart';
import '../widgets/home_ai_section.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/home_dashboard_cards.dart';
import '../widgets/home_hero_banner.dart';
import '../widgets/home_quick_find_section.dart';
import '../widgets/home_sync_and_priority_section.dart';
import '../widgets/home_yesterday_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final SrHomeController _controller;
  late final LogoutController _logoutController;
  late final Worker _logoutSuccessWorker;
  late final Worker _logoutErrorWorker;

  @override
  void initState() {
    super.initState();
    _controller = Get.find<SrHomeController>();
    _logoutController = Get.find<LogoutController>();
    _logoutSuccessWorker = ever(_logoutController.success, _onLogoutSuccess);
    _logoutErrorWorker = ever(_logoutController.error, _onLogoutError);
  }

  void _onLogoutSuccess(bool? success) {
    if (success == true && mounted) {
      context.pushReplacementNamed(Routes.login);
    }
  }

  void _onLogoutError(Object? error) {
    if (error != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    }
  }

  Future<void> _onCheckInComplete() async {
    await _controller.checkIn();
    if (_controller.isCheckedIn.value && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.locale.homeCheckInSuccess)),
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
      backgroundColor: context.color.scaffoldBackground,
      appBar: const HomeAppBar(),
      body: Obx(() {
        if (_controller.isLoading.value) {
          return const Center(child: LoadingIndicator());
        }

        final data = _controller.dashboard.value;
        if (data == null) {
          return const SizedBox.shrink();
        }

        return RefreshIndicator(
          onRefresh: _controller.reloadDashboard,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                HomeHeroBanner(profile: data.profile),
                Gap(context.spacing.s12),
                HomeTerritoryCard(
                  territory: data.territory,
                  onTap: _controller.onTerritoryTap,
                ),
                Gap(context.spacing.s12),
                HomeCashBalanceCard(cashBalance: data.cashBalance),
                Gap(context.spacing.s16),
                HomeCheckInSection(
                  isCheckedIn: _controller.isCheckedIn.value,
                  isLoading: _logoutController.isLoading.value,
                  onCheckInComplete: _onCheckInComplete,
                  onLogoutTap: _logoutController.logout,
                ),
                Gap(context.spacing.s20),
                HomeYesterdaySection(stats: data.yesterdayStats),
                Gap(context.spacing.s16),
                HomeAiInsightCard(insight: data.aiInsight),
                Gap(context.spacing.s12),
                HomeOptimizedRouteCard(
                  route: data.route,
                  onStartRoute: _controller.onStartRoute,
                ),
                Gap(context.spacing.s20),
                const HomeQuickFindSection(),
                Gap(context.spacing.s16),
                HomeOfflineSyncCard(
                  pendingCount: _controller.pendingSyncCount.value,
                  isSyncing: _controller.isSyncing.value,
                  onSync: _controller.syncPendingDrafts,
                ),
                Gap(context.spacing.s20),
                HomePriorityShopsSection(
                  shops: data.priorityShops,
                  onVisitShop: _controller.onVisitShop,
                  onShopView: (_) {},
                ),
                Gap(context.spacing.s24),
              ],
            ),
          ),
        );
      }),
    );
  }
}
