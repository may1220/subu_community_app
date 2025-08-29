import 'package:flutter/material.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/util.dart';

class LostRateWidget extends StatelessWidget {
  final double lostRate;
  const LostRateWidget({
    Key? key,
    required this.lostRate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.error,
          borderRadius: BorderRadius.circular(4)),
      child: Text(
        '${lostRate.toStringAsFixed(2).toMMNumString()} %',
        textAlign: TextAlign.center,
        style: context.labelSmall!
            .copyWith(color: Theme.of(context).colorScheme.onError)
            .toBold,
      ),
    );
  }
}
