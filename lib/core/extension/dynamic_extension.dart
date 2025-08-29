import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/util.dart';

class Dynamic {
  static String toDynamicCurrencyFormat(BuildContext context, dynamic) {
    if (dynamic.runtimeType == int) {
      if (context.isMY) {
        return NumberFormat('###,###', 'en_US').format(dynamic).toMMNumString();
      }
      return NumberFormat('###,###', 'en_US').format(dynamic);
    } else {
      if (context.isMY) {
        return NumberFormat('###,###.00', 'en_US')
            .format(dynamic)
            .toMMNumString();
      }
      return NumberFormat('###,###.00', 'en_US').format(dynamic);
    }
  }
}
