import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:vshop/core/utils/util.dart';

extension Stringext on String {
  String get hardCode {
    return this;
  }
}

extension StringExtension on String? {
  ///
  /// This method will return `DateTime` Object.
  /// [format] is optional default is `yyyy-MM-dd'T'HH:mm:ss.SSSZ`
  /// [isUTC] is optional, default is true,
  ///
  /// Usually, this method use to convert `DateTime` from datetime String of API,
  /// Example:
  /// ```dart
  /// "2022-06-11'T'21:30:00.000Z".toDateTime() // DateTime(2022, 06, 11, 21, 30)
  /// ```
  String toDateTimeFormat(BuildContext context) {
    return this != null
        ? DateFormat('d-MMM-yy', context.locale.toLanguageTag())
            .add_jm()
            .format(
              DateTime.parse(this ?? '').toLocal(),
            )
        : '';
  }

  String toDateFormat(BuildContext context) {
    return this != null
        ? DateFormat('d-MMM-yy', context.locale.toLanguageTag()).format(
            DateTime.parse(this ?? '').toLocal(),
          )
        : '';
  }

  String toMMNumString() {
    var codes = this?.codeUnits.map((e) {
      if (e >= 48 && e <= 57) {
        return e + 4112;
      }
      return e;
    });
    return String.fromCharCodes(codes ?? []);
  }

  String toCurrentLocaleNumString(BuildContext context) {
    if (context.isMY) {
      return toMMNumString();
    }
    return this ?? '';
  }

  String toCurrency(BuildContext context) {
    if (context.isMY) {
      return toMMNumString().mmCurrencyExtension;
    }
    return enCurrencyExtension;
  }

  String toCredit(BuildContext? context) {
    return context != null
        ? (context.isMY ? toMMNumString().mmCreditPoint : enCreditPoint)
        : enCreditPoint;
  }

  String get mmCurrencyExtension => '$this ကျပ်';
  String get enCurrencyExtension => '$this Ks';
  String get mmCreditPoint => '$this ပွိုင့်';
  String get enCreditPoint => '$this Pts';
}
