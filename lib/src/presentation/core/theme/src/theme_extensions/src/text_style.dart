import 'package:flutter/material.dart';

import '../../../../../../core/constants/app_fonts.dart';

class TextStyleExtension extends ThemeExtension<TextStyleExtension> {
  const TextStyleExtension();

  static const _base = TextStyle(fontFamily: AppFonts.solaimanLipi);

  TextStyle get headingLarge {
    return _base.copyWith(
      height: 1.33,
      fontSize: 24,
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
    );
  }

  TextStyle get headingMedium {
    return _base.copyWith(
      height: 1.40,
      fontSize: 20,
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
    );
  }

  TextStyle get headingSmall {
    return _base.copyWith(
      height: 1.33,
      fontSize: 18,
      letterSpacing: 0,
      fontWeight: FontWeight.w500,
    );
  }

  TextStyle get loginWelcome {
    return _base.copyWith(
      height: 1.2,
      fontSize: 32,
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
    );
  }

  TextStyle get loginLabel {
    return _base.copyWith(
      height: 1.4,
      fontSize: 16,
      letterSpacing: 0,
      fontWeight: FontWeight.w500,
    );
  }

  TextStyle get loginButton {
    return _base.copyWith(
      height: 1.2,
      fontSize: 18,
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
    );
  }

  TextStyle get bodyLarge {
    return _base.copyWith(
      height: 1.50,
      fontSize: 16,
      letterSpacing: 0,
      fontWeight: FontWeight.w400,
    );
  }

  TextStyle get bodyMedium {
    return _base.copyWith(
      height: 1.42,
      fontSize: 14,
      letterSpacing: 0,
      fontWeight: FontWeight.w400,
    );
  }

  TextStyle get labelMedium {
    return _base.copyWith(
      height: 1.15,
      fontSize: 14,
      letterSpacing: 1,
      fontWeight: FontWeight.w500,
    );
  }

  @override
  ThemeExtension<TextStyleExtension> copyWith() => const TextStyleExtension();

  @override
  ThemeExtension<TextStyleExtension> lerp(other, t) =>
      const TextStyleExtension();
}
