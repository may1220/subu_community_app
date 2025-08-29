import 'package:flutter/material.dart';
import 'package:skeletons/skeletons.dart';

class ContractLoadingWidget extends StatelessWidget {
  const ContractLoadingWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const SkeletonAvatar(
      style: SkeletonAvatarStyle(
          height: 541,
          width: 341,
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.all(Radius.circular(16))),
    );
  }
}
