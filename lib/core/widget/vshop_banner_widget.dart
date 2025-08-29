import 'package:flutter/material.dart';

class VShopCustomBanner extends StatelessWidget {
  const VShopCustomBanner({
    super.key,
    required this.child,
    required this.isShow,
    required this.bannerTitle,
    required this.bannerColor,
  });
  final bool isShow;
  final Widget child;
  final String bannerTitle;
  final Color bannerColor;

  @override
  Widget build(BuildContext context) {
    return isShow
        ? Banner(
            message: bannerTitle,
            color: bannerColor,
            textStyle: const TextStyle(fontSize: 10, color: Colors.white),
            location: BannerLocation.topEnd,
            child: child,
          )
        : child;
  }
}
