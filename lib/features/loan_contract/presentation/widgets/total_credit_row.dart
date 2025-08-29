import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/lang/locale_keys.g.dart';

class TotalCreditRow extends StatelessWidget {
  const TotalCreditRow({
    Key? key,
    required this.total,
  }) : super(key: key);

  final String total;

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Expanded(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              LocaleKeys.loancontractdetail_total.tr(),
              style: context.titleLarge!.toSemiBold,
            ),
            Expanded(
              child: Text(
                total,
                style: context.titleLarge!.toNormal,
                textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
      ),
    ]);
  }
}
