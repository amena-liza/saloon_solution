part of '../colors.dart';

abstract class LanguageToggleColors {
  const LanguageToggleColors();

  Color get trackBackground;
  Color get selectedBackground;
  Color get selectedText;
  Color get unselectedText;
}

class _LightLanguageToggleColors extends LanguageToggleColors {
  const _LightLanguageToggleColors();

  @override
  Color get trackBackground => _Primitive.languageToggleTrack;

  @override
  Color get selectedBackground => _Primitive.neutral0;

  @override
  Color get selectedText => _Primitive.textPrimary;

  @override
  Color get unselectedText => _Primitive.textPrimary;
}

class _DarkLanguageToggleColors extends LanguageToggleColors {
  const _DarkLanguageToggleColors();

  // TODO: confirm dark value
  @override
  Color get trackBackground => _Primitive.neutral50;

  @override
  Color get selectedBackground => _Primitive.neutral60;

  @override
  Color get selectedText => _Primitive.neutral0;

  @override
  Color get unselectedText => _Primitive.neutral20;
}
