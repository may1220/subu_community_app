import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:vshop/core/extension/currency_format.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/space_divider.dart';
import 'package:vshop/core/widget/vshop_padding_container.dart';
import 'package:vshop/features/transactions/domain/entities/transactions_list.dart';
import 'package:vshop/gen/assets.gen.dart';
import 'package:vshop/lang/locale_keys.g.dart';

class TransactionItem extends StatelessWidget {
  final Transactions transactionList;
  const TransactionItem({
    Key? key,
    required this.transactionList,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return VShopCustomPadding(
        child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              transactionList.credit == 0
                  ? Assets.icons.pointOut.image(height: 35, width: 35)
                  : Assets.icons.credit.image(height: 35, width: 35),
              HorizontalSpaceDivider(16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          transactionList.createdAt!.toDateFormat(context),
                          style: context.labelSmall!.toColor(
                              color:
                                  context.colors.onBackground.withOpacity(0.5)),
                        ),
                      ],
                    ),
                    Text(
                      '${transactionList.decription}',
                      style: context.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        HorizontalSpaceDivider(16),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              _isCash(transactionList.accountType)
                  ? LocaleKeys.general_cash.tr()
                  : LocaleKeys.general_point.tr(),
              style: context.bodyMedium,
            ),
            transactionList.credit == 0
                ? Text(
                    transactionList.debit!.toCurrencyFormat(context),
                    style: context.titleMedium!
                        .toColor(color: context.colors.error),
                  )
                : Text(
                    transactionList.credit!.toCurrencyFormat(context),
                    style: context.titleMedium,
                  )
          ],
        )
      ],
    ));
  }

  bool _isCash(String? accountType) {
    switch (accountType) {
      case 'COMMITTEE_POINT':
        return false;
      case 'COMMITTEE_CASH':
        return true;

      default:
        return false;
    }
  }
}
