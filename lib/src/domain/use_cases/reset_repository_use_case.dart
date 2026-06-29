import 'package:get/get.dart';

import '../../core/di/dependency_injection.dart';
import '../repositories/authentication_repository.dart';
import '../repositories/locale_repository.dart';
import '../repositories/router_repository.dart';

class ResetRepositoryUseCase {
  const ResetRepositoryUseCase();

  /// Removes and re-registers all repository dependencies.
  ///
  /// This clears cached data and ensures fresh repository instances — for
  /// example after logout or when switching business context.
  void call() {
    if (Get.isRegistered<AuthenticationRepository>()) {
      Get.delete<AuthenticationRepository>(force: true);
    }
    if (Get.isRegistered<RouterRepository>()) {
      Get.delete<RouterRepository>(force: true);
    }
    if (Get.isRegistered<LocaleRepository>()) {
      Get.delete<LocaleRepository>(force: true);
    }

    DependencyInjection.registerRepositories();
  }
}
