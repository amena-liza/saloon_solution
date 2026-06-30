part of '../theme_data.dart';

class _InputDecorationLightTheme with ThemeExtensions {
  InputDecorationTheme call() {
    final BorderRadius borderRadius = BorderRadius.circular(
      dimensions.radius.r12,
    );
    final inputBorder = BorderSide(
      color: lightColor.placeholder,
      width: dimensions.spacing.s1,
    );

    return InputDecorationTheme(
      filled: true,
      fillColor: lightColor.inputBackground,
      hintStyle: textStyle.bodyLarge.copyWith(color: lightColor.placeholder),
      labelStyle: textStyle.loginLabel.copyWith(color: lightColor.text.primary),
      contentPadding: EdgeInsets.symmetric(
        vertical: dimensions.spacing.s16,
        horizontal: dimensions.spacing.s16,
      ),
      border: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: inputBorder,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: inputBorder,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(
          color: lightColor.primary,
          width: dimensions.spacing.s1,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(
          color: lightColor.error,
          width: dimensions.spacing.s1,
        ),
      ),
      suffixIconColor: lightColor.icon,
      disabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: inputBorder,
      ),
    );
  }
}

class _InputDecorationDarkTheme with ThemeExtensions {
  InputDecorationTheme call() {
    final BorderRadius borderRadius = BorderRadius.circular(
      dimensions.radius.r12,
    );
    final inputBorder = BorderSide(
      color: darkColor.placeholder,
      width: dimensions.spacing.s1,
    );

    return InputDecorationTheme(
      filled: true,
      fillColor: darkColor.inputBackground,
      hintStyle: textStyle.bodyLarge.copyWith(color: darkColor.placeholder),
      labelStyle: textStyle.loginLabel.copyWith(color: darkColor.text.primary),
      contentPadding: EdgeInsets.symmetric(
        vertical: dimensions.spacing.s16,
        horizontal: dimensions.spacing.s16,
      ),
      border: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: inputBorder,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: inputBorder,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(
          color: darkColor.primary,
          width: dimensions.spacing.s1,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(
          color: darkColor.error,
          width: dimensions.spacing.s1,
        ),
      ),
      suffixIconColor: darkColor.icon,
      disabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: inputBorder,
      ),
    );
  }
}
