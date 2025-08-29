import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:vshop/core/extension/currency_format.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_detail.dart';
import 'package:vshop/gen/assets.gen.dart';
import 'package:vshop/lang/locale_keys.g.dart';

class PaidDetailDialog extends StatelessWidget {
  final ContractDetail contractDetail;
  const PaidDetailDialog({super.key, required this.contractDetail});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: VShopAppBar(
        title: Text(APP_PAGE.paidDetail.toTitle, style: context.headline6),
        type: AppbarType.dialog,
      ),
      body: VShopCustomPadding(
        child: Column(children: [
          Expanded(
            child: Column(
              children: [
                VShopCustomPadding(
                  child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '#${contractDetail.member!.memberId}',
                              style: context.titleSmall!.toBold,
                            ),
                            VerticalSpaceDivider(10),
                            Text(
                              contractDetail.member!.mmMemberName,
                              style: context.titleLarge!.toSemiBold,
                            ),
                            VerticalSpaceDivider(18),
                            Text(
                              '${LocaleKeys.loancontractdetail_paybackdate.tr()} : ${contractDetail.paybackDate!.toDateTimeFormat(context)}',
                              style: context.bodySmall,
                            )
                          ],
                        ),
                        Assets.images.badge.image(height: 85)
                      ]),
                ),
                Expanded(
                    child: VShopCustomPadding(
                  child: Column(children: [
                    VerticalSpaceDivider(AppPadding.p16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${LocaleKeys.paid_lend.tr()} '),
                        Text(contractDetail.borrowedCreditPoint!
                            .toCurrencyFormat(context))
                      ],
                    ),
                    VerticalSpaceDivider(AppPadding.p16),
                    const Divider(),
                    VerticalSpaceDivider(AppPadding.p16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${LocaleKeys.paid_paybackincash.tr()} '),
                        Text(contractDetail.paybackCashAmount!
                            .toCurrencyFormat(context))
                      ],
                    ),
                    VerticalSpaceDivider(AppPadding.p16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${LocaleKeys.paid_paybackincoin.tr()} '),
                        Text(contractDetail.paybackCreditPoint!
                            .toCurrencyFormat(context))
                      ],
                    ),
                  ]),
                ))
              ],
            ),
          ),
        ]),
      ),
    );
  }
}
