part of '../colors.dart';

abstract class ShopColors {
  const ShopColors();

  Color get cardAccent;
  Color get shopIconBackground;
  Color get shopIconForeground;
  Color get cardBackground;
  Color get cardShadow;
  Color get filterChipSelected;
  Color get filterChipUnselected;
  Color get filterChipUnselectedText;
  Color get tagDotGreen;
  Color get tagDotRed;
  Color get tagDotOrange;
  Color get visitStatusGreen;
  Color get visitStatusRed;
  Color get visitStatusYellow;
  Color get visitStatusPurple;
  Color get aiCardBackground;
  Color get aiIconBackground;
  Color get statCardBackground;
  Color get statCardBorder;
  Color get tagChipBackground;
  Color get tagChipDot;
  Color get ordersCardBorder;
  Color get bottomCardBackground;
  Color get gpsBadgeBackground;
  Color get gpsBadgeText;
  Color get productCardBackground;
}

class _LightShopColors extends ShopColors {
  const _LightShopColors();

  @override
  Color get cardAccent => const Color(0xFFF5A623);

  @override
  Color get shopIconBackground => const Color(0xFFF0F0F0);

  @override
  Color get shopIconForeground => _Primitive.neutral40;

  @override
  Color get cardBackground => _Primitive.neutral0;

  @override
  Color get cardShadow => const Color(0x1A000000);

  @override
  Color get filterChipSelected => _Primitive.brand;

  @override
  Color get filterChipUnselected => _Primitive.neutral0;

  @override
  Color get filterChipUnselectedText => _Primitive.textPrimary;

  @override
  Color get tagDotGreen => const Color(0xFF2E9E5B);

  @override
  Color get tagDotRed => _Primitive.brand;

  @override
  Color get tagDotOrange => const Color(0xFFE67E22);

  @override
  Color get visitStatusGreen => const Color(0xFF2E9E5B);

  @override
  Color get visitStatusRed => const Color(0xFFE84393);

  @override
  Color get visitStatusYellow => const Color(0xFFF39C12);

  @override
  Color get visitStatusPurple => const Color(0xFF8E44AD);

  @override
  Color get aiCardBackground => const Color(0xFFFFF0F3);

  @override
  Color get aiIconBackground => const Color(0xFFFFE0E6);

  @override
  Color get statCardBackground => _Primitive.neutral0;

  @override
  Color get statCardBorder => _Primitive.neutral30;

  @override
  Color get tagChipBackground => const Color(0xFFF5F5F5);

  @override
  Color get tagChipDot => _Primitive.neutral40;

  @override
  Color get ordersCardBorder => _Primitive.neutral30;

  @override
  Color get bottomCardBackground => _Primitive.neutral0;

  @override
  Color get gpsBadgeBackground => const Color(0xFFE8F5E9);

  @override
  Color get gpsBadgeText => const Color(0xFF2E9E5B);

  @override
  Color get productCardBackground => _Primitive.neutral0;
}

class _DarkShopColors extends ShopColors {
  const _DarkShopColors();

  @override
  Color get cardAccent => const Color(0xFFF5A623);

  @override
  Color get shopIconBackground => const Color(0xFF2A2A2A);

  @override
  Color get shopIconForeground => _Primitive.neutral20;

  @override
  Color get cardBackground => const Color(0xFF2A2A2A);

  @override
  Color get cardShadow => const Color(0x33000000);

  @override
  Color get filterChipSelected => _Primitive.brand;

  @override
  Color get filterChipUnselected => const Color(0xFF2A2A2A);

  @override
  Color get filterChipUnselectedText => _Primitive.neutral0;

  @override
  Color get tagDotGreen => const Color(0xFF2E9E5B);

  @override
  Color get tagDotRed => _Primitive.brand;

  @override
  Color get tagDotOrange => const Color(0xFFE67E22);

  @override
  Color get visitStatusGreen => const Color(0xFF2E9E5B);

  @override
  Color get visitStatusRed => const Color(0xFFE84393);

  @override
  Color get visitStatusYellow => const Color(0xFFF39C12);

  @override
  Color get visitStatusPurple => const Color(0xFF8E44AD);

  @override
  Color get aiCardBackground => const Color(0xFF3A2A2E);

  @override
  Color get aiIconBackground => const Color(0xFF4A3035);

  @override
  Color get statCardBackground => const Color(0xFF2A2A2A);

  @override
  Color get statCardBorder => _Primitive.neutral50;

  @override
  Color get tagChipBackground => const Color(0xFF333333);

  @override
  Color get tagChipDot => _Primitive.neutral20;

  @override
  Color get ordersCardBorder => _Primitive.neutral50;

  @override
  Color get bottomCardBackground => const Color(0xFF2A2A2A);

  @override
  Color get gpsBadgeBackground => const Color(0xFF1B3A1B);

  @override
  Color get gpsBadgeText => const Color(0xFF2E9E5B);

  @override
  Color get productCardBackground => const Color(0xFF2A2A2A);
}
