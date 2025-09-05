import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vshop/core/utils/resources/font_manager.dart';
import 'package:easy_localization/easy_localization.dart';

extension ContextExtensions on BuildContext {
  bool get mounted {
    try {
      widget;
      return true;
    } catch (e) {
      return false;
    }
  }
}

extension TypographyUtils on BuildContext {
  ThemeData get theme => Theme.of(this);
  BuildContext get context => this;
  ColorScheme get colorScheme => theme.colorScheme;

  TextTheme get textTheme => context.locale.toString() ==
          context.supportedLocales.first.toLanguageTag()
      // ? theme.textTheme
      // : theme.textTheme;
      ? GoogleFonts.robotoTextTheme(theme.textTheme)
      : GoogleFonts.robotoTextTheme(theme.textTheme);

  ColorScheme get colors => theme.colorScheme;

  TextStyle? get displayLarge => textTheme.displayLarge?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get displayMedium => textTheme.displayMedium?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get displaySmall => textTheme.displaySmall?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get headlineLarge => textTheme.headlineLarge?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get headlineMedium => textTheme.headlineMedium?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get headlineSmall => textTheme.headlineSmall?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get titleLarge => textTheme.titleLarge?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get titleMedium => textTheme.titleMedium?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get titleSmall => textTheme.titleSmall?.copyWith(
        color: colors.onSurface,
      );

  TextStyle? get bodyLarge => textTheme.bodyLarge?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get bodyMedium => textTheme.bodyMedium?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get bodySmall => textTheme.bodySmall?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get labelLarge => textTheme.labelLarge?.copyWith(
        color: colors.onSurface,
      );

  TextStyle? get labelMedium => textTheme.labelMedium?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get labelSmall => textTheme.labelSmall?.copyWith(
        color: colors.onSurface,
      );

//additional testing
  TextStyle? get overline => textTheme.headlineMedium?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get caption => textTheme.titleMedium?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get headline1 => textTheme.headlineLarge?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get headline2 => textTheme.headlineMedium?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get headline3 => textTheme.headlineMedium?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get headline4 => textTheme.headlineSmall?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get headline5 => textTheme.headlineMedium?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get headline6 => textTheme.headlineSmall?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get subtitle1 => textTheme.titleMedium?.copyWith(
        color: colors.onSurface,
      );
  TextStyle? get subtitle2 => textTheme.titleMedium?.copyWith(
        color: colors.onSurface,
      );

  ///Custom
  TextStyle? get vshopTitle => textTheme.titleLarge
      ?.copyWith(color: colors.primary, fontWeight: FontWeightManager.bold);

  TextStyle? get vshop20 => textTheme.titleLarge?.copyWith(
        fontSize: 20,
        color: colors.onSurface,
      );

  TextStyle? get buttonText => textTheme.titleMedium?.copyWith(
      color: colors.onPrimary, fontWeight: FontWeightManager.semiBold);
}

extension TextFontWeightExtension on TextStyle {
  TextStyle get toThin => copyWith(fontWeight: FontWeightManager.thin);
  TextStyle get toExtraLight =>
      copyWith(fontWeight: FontWeightManager.extraLight);
  TextStyle get toLight => copyWith(fontWeight: FontWeightManager.light);
  TextStyle get toNormal => copyWith(fontWeight: FontWeightManager.normal);
  TextStyle get toMedium => copyWith(fontWeight: FontWeightManager.medium);
  TextStyle get toSemiBold => copyWith(fontWeight: FontWeightManager.semiBold);
  TextStyle get toBold => copyWith(fontWeight: FontWeightManager.bold);
  TextStyle get toExtraBold =>
      copyWith(fontWeight: FontWeightManager.extraBold);
  TextStyle get toBlack => copyWith(fontWeight: FontWeightManager.black);

  TextStyle toColor({required Color color}) => copyWith(color: color);
}

/// NAME         SIZE  WEIGHT  SPACING
///2021 guideline
/// displayLarge 57.0  regular  -
/// displayM     45.0  regular  -
/// displaySmall 36.0  regular  -
/// headlineL    32.0  regular  -
/// headlineM    28.0  regular  -
/// headlineS    24.0  regular  -
/// titleLarge   22.0  Medium   -
/// titleMedium  16.0  Medium   -
/// titleSmall   14.0  Medium   -
/// labelLarge   14.0  Medium   -
/// labelMedium  12.0  Medium   -
/// labelSmall   11.0  Medium   -
/// bodyLarge    16.0  regular  -
/// bodyMedium   14.0  regular  -
/// bodySmall    12.0  regular  -

///2018 guideline
/// headline1    96.0  light   -1.5
/// headline2    60.0  light   -0.5
/// headline3    48.0  regular  0.0
/// headline4    34.0  regular  0.25
/// headline5    24.0  regular  0.0
/// headline6    20.0  medium   0.15
/// subtitle1    16.0  regular  0.15
/// subtitle2    14.0  medium   0.1
/// body1        16.0  regular  0.5   (bodyText1)
/// body2        14.0  regular  0.25  (bodyText2)
/// button       14.0  medium   1.25
/// caption      12.0  regular  0.4
/// overline     10.0  regular  1.5

/// Thin, the least thick
//static const FontWeight w100 = FontWeight._(0);

/// Extra-light
// static const FontWeight w200 = FontWeight._(1);

/// Light
//static const FontWeight w300 = FontWeight._(2);

/// Normal / regular / plain
//static const FontWeight w400 = FontWeight._(3);

/// Medium
//static const FontWeight w500 = FontWeight._(4);

/// Semi-bold
//static const FontWeight w600 = FontWeight._(5);

/// Bold
//static const FontWeight w700 = FontWeight._(6);

/// Extra-bold
//static const FontWeight w800 = FontWeight._(7);

/// Black, the most thick
//static const FontWeight w900 = FontWeight._(8);

/// The default font weight.
//static const FontWeight normal = w400;

/// A commonly used font weight that is heavier than normal.
//static const FontWeight bold = w700;

extension BreakpointUtils on BoxConstraints {
  bool get isTablet => maxWidth > 730;
  bool get isDesktop => maxWidth > 1200;
  bool get isMobile => !isTablet && !isDesktop;
}

extension LocaleSupport on BuildContext {
  BuildContext get context => this;

  bool get isMY => context.locale == const Locale('my');
  bool get isEn => context.locale == const Locale('en');
}
