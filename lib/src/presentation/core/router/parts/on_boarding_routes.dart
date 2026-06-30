part of '../router.dart';

List<GoRoute> _onboardingRoutes() {
  return [
    GoRoute(
      path: Routes.onboarding,
      name: Routes.onboarding,
      pageBuilder: (context, state) {
        return const MaterialPage(child: OnboardingPage());
      },
    ),
  ];
}
