import 'package:flutter/material.dart';
import 'package:vshop/core/widget/widget.dart';

class PlaceHolderItemWidget extends StatelessWidget {
  const PlaceHolderItemWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(5, ((index) {
        return Column(
          children: [
            VerticalSpaceDivider(8),
            Container(
              height: 12,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Theme.of(context).colorScheme.tertiaryContainer,
              ),
            ),
          ],
        );
      })),
    );
  }
}
