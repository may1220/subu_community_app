import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/util.dart';

extension IntX on int? {
  String toCurrencyFormat(BuildContext context) {
    if (context.isMY) {
      return NumberFormat('###,###', 'en_US').format(this).toMMNumString();
    }
    return NumberFormat('###,###', 'en_US').format(this);
  }
}
