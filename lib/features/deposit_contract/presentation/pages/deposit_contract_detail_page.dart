import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:vshop/core/extension/currency_format.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/space_divider.dart';
import 'package:vshop/core/widget/vshop_appbar.dart';
import 'package:vshop/core/widget/vshop_padding_container.dart';
import 'package:vshop/features/deposit_contract/deposit_contract.dart';
import 'package:vshop/gen/assets.gen.dart';
import 'package:vshop/lang/locale_keys.g.dart';

class DepositContractDetailPage extends StatelessWidget {
  final DepositContract depositContract;
  const DepositContractDetailPage({
    required this.depositContract,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: VShopAppBar(
        title: Text('${depositContract.depositId}', style: context.headline6),
        type: AppbarType.dialog,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: VShopCustomPadding(
              child: Column(children: [
                VerticalSpaceDivider(12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocaleKeys.depositcontract_depositcontract.tr(),
                      style: context.titleLarge,
                    ),
                    Assets.images.original.image(width: 60)
                  ],
                ),
                VerticalSpaceDivider(36),
                _textItemRow(
                    context,
                    LocaleKeys.depositcontract_villagename.tr(),
                    '${context.isEn ? depositContract.enVillageName : depositContract.mmVillageName}'),
                VerticalSpaceDivider(34),
                _textItemRow(
                    context,
                    LocaleKeys.depositcontract_officelocation.tr(),
                    '${context.isEn ? depositContract.enOfficeName : depositContract.mmOfficeName}'),
                VerticalSpaceDivider(34),
                _textItemRow(
                    context,
                    LocaleKeys.depositcontract_depositdatetime.tr(),
                    depositContract.depositDate!.toDateTimeFormat(context)),
                VerticalSpaceDivider(34),
                _textItemRow(
                    context,
                    LocaleKeys.depositcontract_depositcash.tr(),
                    depositContract.cashAmount!
                        .toCurrencyFormat(context)
                        .toCurrency(context)),
                VerticalSpaceDivider(34),
                _textItemRow(
                    context,
                    LocaleKeys.depositcontract_creditpoint.tr(),
                    depositContract.creditPoint!
                        .toCurrencyFormat(context)
                        .toCredit(context)),
                VerticalSpaceDivider(34),
                _textItemRow(
                    context,
                    LocaleKeys.depositcontract_exchangerate.tr(),
                    '${depositContract.exchangeRate}'
                        .toCurrentLocaleNumString(context)),
                VerticalSpaceDivider(34),
                _textItemRow(
                    context,
                    LocaleKeys.depositcontract_nextdepositdate.tr(),
                    depositContract.nextDepositDate!.toDateTimeFormat(context)),
                VerticalSpaceDivider(34),
                _textItemRow(
                    context,
                    LocaleKeys.depositcontract_accountantname.tr(),
                    '${depositContract.accountantName}'),
                VerticalSpaceDivider(34),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Assets.images.paid.image(width: 100),
                    Assets.images.sign.image(width: 60)
                  ],
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  Row _textItemRow(BuildContext context, String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: context.bodyMedium,
        ),
        Expanded(
          child: Text(
            value,
            style: context.bodyMedium,
            textAlign: TextAlign.end,
          ),
        )
      ],
    );
  }
}
