import 'package:flutter/material.dart';
import 'package:skeletons/skeletons.dart';
import 'package:vshop/core/utils/util.dart';

class ShopLoadingWidget extends StatelessWidget {
  const ShopLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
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
            child: SkeletonAvatar(
              style: SkeletonAvatarStyle(
                  width: double.infinity,
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.all(Radius.circular(16))),
            ),
          );
        },
      ),
    );
  }
}
