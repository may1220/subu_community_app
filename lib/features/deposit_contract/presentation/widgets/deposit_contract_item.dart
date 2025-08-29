import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/extension/currency_format.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/space_divider.dart';
import 'package:vshop/core/widget/vshop_padding_container.dart';
import 'package:vshop/features/deposit_contract/deposit_contract.dart';
import 'package:vshop/gen/assets.gen.dart';
import 'package:vshop/lang/locale_keys.g.dart';

class DepositContractItem extends StatelessWidget {
  final DepositContract depositContract;
  const DepositContractItem({
    required this.depositContract,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.only(right: 16),
        child: Card(
          elevation: 2,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              context.goNamed(APP_PAGE.depositContractDetail.toName,
                  queryParameters: {
                    'deposit_id': depositContract.id.toString()
                  });
            },
            child: VShopCustomPadding(
              child: Stack(
                children: [
                  Column(children: [
                    VerticalSpaceDivider(33),
                    Center(
                      child: Text(
                        LocaleKeys.depositcontract_depositcontract.tr(),
                        style: context.titleMedium,
                      ),
                    ),
                    VerticalSpaceDivider(12),
                    Center(
                      child: Text(
                        '${depositContract.depositId}',
                        style: context.labelMedium,
                      ),
                    ),
                    VerticalSpaceDivider(22),
                    _textItemRow(
                        context,
                        LocaleKeys.depositcontract_villagename.tr(),
                        '${context.isEn ? depositContract.enVillageName : depositContract.mmVillageName}'),
                    VerticalSpaceDivider(16),
                    _textItemRow(
                        context,
                        LocaleKeys.depositcontract_officelocation.tr(),
                        '${context.isEn ? depositContract.enOfficeName : depositContract.mmOfficeName}'),
                    VerticalSpaceDivider(16),
                    _textItemRow(
                        context,
                        LocaleKeys.depositcontract_depositdatetime.tr(),
                        depositContract.depositDate!.toDateTimeFormat(context)),
                    VerticalSpaceDivider(16),
                    _textItemRow(
                        context,
                        LocaleKeys.depositcontract_depositcash.tr(),
                        depositContract.cashAmount!
                            .toCurrencyFormat(context)
                            .toCurrency(context)),
                    VerticalSpaceDivider(16),
                    _textItemRow(
                        context,
                        LocaleKeys.depositcontract_creditpoint.tr(),
                        depositContract.creditPoint!
                            .toCurrencyFormat(context)
                            .toCredit(context)),
                    VerticalSpaceDivider(16),
                    _textItemRow(
                        context,
                        LocaleKeys.depositcontract_exchangerate.tr(),
                        '${depositContract.exchangeRate}'
                            .toCurrentLocaleNumString(context)),
                    VerticalSpaceDivider(16),
                    _textItemRow(
                        context,
                        LocaleKeys.depositcontract_nextdepositdate.tr(),
                        depositContract.nextDepositDate!
                            .toDateTimeFormat(context)),
                    VerticalSpaceDivider(16),
                    _textItemRow(
                        context,
                        LocaleKeys.depositcontract_accountantname.tr(),
                        '${depositContract.accountantName}'),
                    VerticalSpaceDivider(16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Assets.images.paid.image(width: 80),
                        SizedBox(child: Assets.images.sign.image(width: 60))
                      ],
                    ),
                  ]),
                  Positioned(
                    top: 18,
                    right: 0,
                    child: Assets.images.original.image(width: 40),
                  ),
                ],
              ),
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
        Expanded(
          child: Text(
            title,
            style: context.bodyMedium,
          ),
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
