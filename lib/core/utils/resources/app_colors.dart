import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryColor = Color(0xFF604031);

  static const Color secondaryColor = Color(0xffFCC562);
  static const Color white = Color(0xffffffff);
  static const Color black = Color(0xff000000);
  static const Color deepGrey = Color(0xff9A9A9A);

  static const Color darkGrey = Color(0xffB4B4B4);
  static const Color lightGrey = Color(0xffEBE9E9);
  static const Color grey = Color.fromARGB(255, 50, 49, 49);

  static const Color errorColor = Color(0xffFF0000);
  static const Color informationColor = Color(0xff007BC3);
  static const Color warningColor = Color(0xffF0A82F);
  static const Color successColor = Color(0xff21A679);

  static const Color secondaryTextColor = Color.fromARGB(122, 0, 0, 0);

  static const textFieldBackground = Color(0xffd9d9d9);
  static const textGreyColor = Color(0xff545454);

  static const scaffoldBackground = Color.fromARGB(255, 255, 255, 255);
}

extension HexColor on Color {
  static Color fromHex(String hexColorString) {
    hexColorString = hexColorString.replaceAll('#', '');
    if (hexColorString.length == 6) {
      hexColorString = "FF$hexColorString"; // 8 char with opacity 100%
    }
    return Color(int.parse(hexColorString, radix: 16));
  }
}
