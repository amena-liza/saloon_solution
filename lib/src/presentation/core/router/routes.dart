class Routes {
  static const String initial = '/';
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';

  static const String login = '/login';
  static const String resetPassword = 'reset-password';
  static const String emailVerification = 'email-verification';
  static const String createNewPassword = 'create-new-password';
  static const String resetPasswordSuccess = 'reset-password-success';
  static const String registration = 'registration';

  static const String home = '/home';
  static const String shops = '/shops';
  static const String addShop = '/shops/add';
  static const String cash = '/cash';
  static const String report = '/report';
  static const String profile = '/profile';
  static const String shopDetail = '/shop/:shopId';
  static const String orderEntry = '/shop/:shopId/order';
  static const String checkIn = '/shop/:shopId/check-in';
  static const String cashCollection = '/cash-collection';
  static const String damageEntry = '/damage-entry';
  static const String damageDeduction = '/shop/:shopId/damage-deduction';
  static const String shopDamageEntry = '/shop/:shopId/damage-entry';
  static const String cartSummary = '/shop/:shopId/cart';
  static const String orderSubmitConfirmation =
      '/shop/:shopId/order-confirmation';
}
