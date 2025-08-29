import 'package:flutter/material.dart';
import 'package:skeletons/skeletons.dart';

class MemberListLoadingWidget extends StatelessWidget {
  const MemberListLoadingWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SkeletonListView(
      item: const MembeLoadingItem(),
    );
  }
}

class MembeLoadingItem extends StatelessWidget {
  const MembeLoadingItem({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SkeletonListTile(
      verticalSpacing: 12,
      leadingStyle: const SkeletonAvatarStyle(
          width: 60, height: 60, shape: BoxShape.circle),
      titleStyle: SkeletonLineStyle(
          height: 16,
          minLength: 200,
          randomLength: true,
          borderRadius: BorderRadius.circular(12)),
      subtitleStyle: SkeletonLineStyle(
          height: 12,
          maxLength: 200,
          randomLength: true,
          borderRadius: BorderRadius.circular(12)),
      hasSubtitle: true,
    );
  }
}
