import 'package:flutter/material.dart';

import '../utils/util.dart';

class VShopCustomPadding extends StatelessWidget {
  final double? verticle;
  final double? horizontal;
  final Widget child;

  const VShopCustomPadding(
      {this.horizontal, this.verticle, super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.symmetric(
            vertical: verticle ?? 6,
            horizontal: horizontal ?? AppPadding.horizontalPadding),
        child: child);
  }
}
