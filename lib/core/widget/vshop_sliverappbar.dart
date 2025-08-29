import 'package:flutter/material.dart';
import 'package:vshop/core/widget/widget.dart';

class VshopSliverAppBar extends StatelessWidget {
  const VshopSliverAppBar({
    Key? key,
    required this.title,
    this.onFieldSubmitted,
    this.onQRButtonClick,
    this.onClearText,
  }) : super(key: key);

  final String? title;
  final Function(String)? onFieldSubmitted;
  final Function()? onQRButtonClick;
  final Function()? onClearText;

  @override
  Widget build(BuildContext context) {
    var controller = TextEditingController();
    return SliverAppBar(
      title: Text(title ?? ""),
      scrolledUnderElevation: 0,
      snap: false,
      pinned: true,
      floating: false,
      bottom: PreferredSize(
        preferredSize: const Size(double.infinity, 60),
        child: VShopCustomPadding(
          child: VShopSearchForm(
            withQr: true,
            controller: controller,
            onClearText: onClearText,
            onFieldSubmitted: onFieldSubmitted,
            onQRButtonClick: onQRButtonClick,
          ),
        ),
      ),
    );
  }
}
