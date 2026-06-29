import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'src/core/di/dependency_injection.dart';
import 'src/core/gen/l10n/app_localizations.dart';
import 'src/presentation/core/application_state/localization_controller/localization_controller.dart';
import 'src/presentation/core/router/router.dart';
import 'src/presentation/core/theme/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DependencyInjection.init();
  appRouter = createAppRouter();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localizationController = Get.find<LocalizationController>();

    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.5,
      child: Obx(
        () => MaterialApp.router(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: localizationController.locale,
          theme: context.lightTheme,
          darkTheme: context.darkTheme,
          themeMode: ThemeMode.system,
          routerConfig: appRouter,
        ),
      ),
    );
  }
}
