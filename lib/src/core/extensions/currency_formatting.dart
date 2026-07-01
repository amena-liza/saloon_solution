import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/order_entity.dart';
import '../../domain/entities/shop_entity.dart';
import '../gen/l10n/app_localizations.dart';
import 'app_localization.dart';

extension CurrencyFormatting on BuildContext {
  String formatCurrency(double amount, {bool includeSuffix = true}) {
    final localeCode = Localizations.localeOf(this).languageCode;
    final formatter = NumberFormat('#,##0', localeCode);
    final formatted = formatter.format(amount.round());
    if (!includeSuffix) return formatted;
    return '$formatted ${localeCode == 'bn' ? 'টাকা' : 'BDT'}';
  }

  String formatCurrencyWithSymbol(double amount) {
    final localeCode = Localizations.localeOf(this).languageCode;
    final suffix = localeCode == 'bn' ? 'টাকা' : 'BDT';
    return '৳${formatCurrency(amount, includeSuffix: false)} $suffix';
  }

  String formatCurrencyCompactSymbol(double amount) {
    return '৳ ${formatCurrency(amount, includeSuffix: false)}';
  }

  String formatCurrencyCompact(double amount) {
    if (amount >= 1000) {
      final k = amount / 1000;
      final formatted = k == k.roundToDouble()
          ? formatCount(k)
          : formatCount(double.parse(k.toStringAsFixed(1)));
      return '৳ $formatted K';
    }
    return formatCurrency(amount);
  }

  String formatCount(num value) {
    final localeCode = Localizations.localeOf(this).languageCode;
    return NumberFormat.decimalPattern(localeCode).format(value);
  }

  String formatDays(int days) {
    return locale.shopDetailDays(formatCount(days));
  }
}

extension ShopTagLocalization on AppLocalizations {
  String shopTagLabel(ShopTag tag) {
    return switch (tag) {
      ShopTag.regular => shopTagRegular,
      ShopTag.risky => shopTagRisky,
      ShopTag.slowPayment => shopTagSlowPayment,
      ShopTag.newCustomer => shopTagNewCustomer,
      ShopTag.closed => shopTagClosed,
      ShopTag.riskyEnvironment => shopTagRiskyEnvironment,
      ShopTag.highValue => shopTagHighValue,
      ShopTag.longBreak => shopTagLongBreak,
    };
  }

  String shopVisitStatusLabel(ShopVisitStatus status) {
    return switch (status) {
      ShopVisitStatus.visitCompleted => shopVisitStatusCompleted,
      ShopVisitStatus.active => shopVisitStatusActive,
      ShopVisitStatus.inactive => shopVisitStatusInactive,
      ShopVisitStatus.onboarding => shopVisitStatusOnboarding,
      ShopVisitStatus.closed => shopVisitStatusClosed,
    };
  }

  String shopTypeName(ShopType type) {
    return switch (type) {
      ShopType.retail => shopTypeRetail,
      ShopType.wholesale => shopTypeWholesale,
      ShopType.dealer => shopTypeDealer,
      ShopType.superShop => shopTypeSuperShop,
    };
  }

  String productCategoryLabel(String labelKey) {
    return switch (labelKey) {
      'shopOrderCategoryAi' => shopOrderCategoryAi,
      'shopOrderCategoryCookies' => shopOrderCategoryCookies,
      'shopOrderCategoryBread' => shopOrderCategoryBread,
      'shopOrderCategoryLachcha' => shopOrderCategoryLachcha,
      _ => labelKey,
    };
  }

  String syncStatusLabel(SyncStatus status) {
    return switch (status) {
      SyncStatus.pending => syncStatusPending,
      SyncStatus.syncing => syncStatusSyncing,
      SyncStatus.synced => syncStatusSynced,
      SyncStatus.failed => syncStatusFailed,
    };
  }

  String damageReasonLabel(DamageReason reason) {
    return switch (reason) {
      DamageReason.transportDamage => damageReasonTransport,
      DamageReason.expiredProduct => damageReasonExpired,
      DamageReason.packagingIssue => damageReasonPackaging,
      DamageReason.other => damageReasonOther,
    };
  }
}
