import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:vshop/core/utils/util.dart';

class ShopLoadingWidget extends StatelessWidget {
  const ShopLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: Padding(
        padding: EdgeInsets.symmetric(
            vertical: AppPadding.p8, horizontal: AppPadding.horizontalPadding),
        child: GridView.builder(
          itemCount: 10,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              mainAxisExtent: 180,
              maxCrossAxisExtent: 182),
          itemBuilder: (BuildContext context, int index) {
            return const Card(
              child: SizedBox.expand(),
            );
          },
        ),
      ),
    );
  }
}
