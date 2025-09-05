import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ContractLoadingWidget extends StatelessWidget {
  const ContractLoadingWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: Container(
        height: 541,
        width: 341,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
    );
  }
}
