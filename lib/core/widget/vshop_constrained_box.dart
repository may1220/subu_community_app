import 'package:flutter/material.dart';

class VShopConstrainedBox extends StatelessWidget {
  final Widget child;
  const VShopConstrainedBox({
    Key? key,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 450), child: child),
    );
  }
}
