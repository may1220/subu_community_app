import 'package:flutter/material.dart';
import 'package:vshop/core/extension/currency_format.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/widget.dart';

class LandedMemberData {
  final String memberId, mmName, status;
  final int landedCreditPoint;
  LandedMemberData(
    this.memberId,
    this.mmName,
    this.status,
    this.landedCreditPoint,
  );
}

class LandedMemberItem extends StatelessWidget {
  final VoidCallback? onTab;
  final LandedMemberData data;
  const LandedMemberItem({
    required this.data,
    this.onTab,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTab,
      child: VShopCustomPadding(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('#${data.memberId}',
                style: context.labelMedium!.toColor(
                    color: data.status == 'lost'
                        ? colorScheme.error
                        : colorScheme.onBackground.withOpacity(0.5))),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: Text(
                  data.mmName,
                  style: context.bodyMedium!.toColor(
                      color: data.status == 'lost'
                          ? colorScheme.error
                          : colorScheme.onBackground),
                )),
                Text(
                  data.landedCreditPoint
                      .toCurrencyFormat(context)
                      .toCredit(context),
                  style: context.bodyLarge!.toColor(
                      color: data.status == 'lost'
                          ? colorScheme.error
                          : colorScheme.onBackground),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
