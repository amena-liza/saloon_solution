part of '../colors.dart';

abstract class HomeColors {
  const HomeColors();

  Color get heroGradientStart;
  Color get heroGradientEnd;
  Color get cardBackground;
  Color get cardBorder;
  Color get cardShadow;
  Color get cashAmount;
  Color get progressTrack;
  Color get yesterdaySectionBackground;
  Color get statCardBackground;
  Color get statCardBorder;
  Color get aiInsightBackground;
  Color get aiInsightBorder;
  Color get aiInsightIconBackground;
  Color get offlineSyncBorder;
  Color get offlineSyncHeader;
  Color get syncButtonBackground;
  Color get syncButtonText;
  Color get routeStepperLine;
  Color get routeStepperCompleted;
  Color get routeStepperCurrent;
  Color get routeStepperUpcoming;
  Color get checkInTrack;
  Color get checkInTrackFill;
  Color get quickFindBackground;
  Color get priorityShopDue;
}

class _LightHomeColors extends HomeColors {
  const _LightHomeColors();

  @override
  Color get heroGradientStart => const Color(0xFFFFF8F0);

  @override
  Color get heroGradientEnd => const Color(0xFFFEF3E5);

  @override
  Color get cardBackground => _Primitive.neutral0;

  @override
  Color get cardBorder => const Color(0xFFE8E8E8);

  @override
  Color get cardShadow => const Color(0x0D000000);

  @override
  Color get cashAmount => const Color(0xFF2E9E5B);

  @override
  Color get progressTrack => const Color(0xFFE8E8E8);

  @override
  Color get yesterdaySectionBackground => const Color(0xFFFFF5F5);

  @override
  Color get statCardBackground => _Primitive.neutral0;

  @override
  Color get statCardBorder => const Color(0xFFF0F0F0);

  @override
  Color get aiInsightBackground => const Color(0xFFF0F7FF);

  @override
  Color get aiInsightBorder => const Color(0xFFB3D4FC);

  @override
  Color get aiInsightIconBackground => const Color(0xFFE8E0FF);

  @override
  Color get offlineSyncBorder => const Color(0xFFB3D4FC);

  @override
  Color get offlineSyncHeader => const Color(0xFF1A7F8E);

  @override
  Color get syncButtonBackground => const Color(0xFFE8F5E9);

  @override
  Color get syncButtonText => const Color(0xFF2E9E5B);

  @override
  Color get routeStepperLine => const Color(0xFFD5DCE4);

  @override
  Color get routeStepperCompleted => const Color(0xFF2E9E5B);

  @override
  Color get routeStepperCurrent => _Primitive.brand;

  @override
  Color get routeStepperUpcoming => const Color(0xFFB3D4FC);

  @override
  Color get checkInTrack => _Primitive.neutral0;

  @override
  Color get checkInTrackFill => const Color(0xFFFFE8EA);

  @override
  Color get quickFindBackground => _Primitive.neutral0;

  @override
  Color get priorityShopDue => _Primitive.brand;
}

class _DarkHomeColors extends HomeColors {
  const _DarkHomeColors();

  @override
  Color get heroGradientStart => const Color(0xFF2A2520);

  @override
  Color get heroGradientEnd => _Primitive.darkScaffold;

  @override
  Color get cardBackground => const Color(0xFF2A2A2A);

  @override
  Color get cardBorder => _Primitive.neutral50;

  @override
  Color get cardShadow => const Color(0x33000000);

  @override
  Color get cashAmount => const Color(0xFF4CAF50);

  @override
  Color get progressTrack => _Primitive.neutral50;

  @override
  Color get yesterdaySectionBackground => const Color(0xFF3A2A2A);

  @override
  Color get statCardBackground => const Color(0xFF333333);

  @override
  Color get statCardBorder => _Primitive.neutral50;

  @override
  Color get aiInsightBackground => const Color(0xFF1A2A3A);

  @override
  Color get aiInsightBorder => const Color(0xFF3A5A7A);

  @override
  Color get aiInsightIconBackground => const Color(0xFF3A3050);

  @override
  Color get offlineSyncBorder => const Color(0xFF3A5A7A);

  @override
  Color get offlineSyncHeader => const Color(0xFF4DB6AC);

  @override
  Color get syncButtonBackground => const Color(0xFF1B3A1B);

  @override
  Color get syncButtonText => const Color(0xFF4CAF50);

  @override
  Color get routeStepperLine => _Primitive.neutral50;

  @override
  Color get routeStepperCompleted => const Color(0xFF4CAF50);

  @override
  Color get routeStepperCurrent => _Primitive.brand;

  @override
  Color get routeStepperUpcoming => const Color(0xFF3A5A7A);

  @override
  Color get checkInTrack => const Color(0xFF333333);

  @override
  Color get checkInTrackFill => const Color(0xFF4A2025);

  @override
  Color get quickFindBackground => const Color(0xFF2A2A2A);

  @override
  Color get priorityShopDue => _Primitive.brand;
}
