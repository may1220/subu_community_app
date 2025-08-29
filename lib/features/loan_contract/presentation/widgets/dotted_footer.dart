import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:vshop/core/widget/widget.dart';

class DottedFooterPanel extends StatelessWidget {
  final Widget child;
  const DottedFooterPanel({Key? key, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
        strokeWidth: 2,
        color: Theme.of(context).colorScheme.outline,
        dashPattern: const [3, 3],
        customPath: (_) => Path()..lineTo(MediaQuery.of(context).size.width, 0),
        child: VShopCustomPadding(
          verticle: 16,
          child: child,
        ));
  }
}
