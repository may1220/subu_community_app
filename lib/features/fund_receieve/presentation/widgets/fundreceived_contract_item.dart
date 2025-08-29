import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/extension/currency_format.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/space_divider.dart';
import 'package:vshop/core/widget/vshop_padding_container.dart';
import 'package:vshop/features/deposit_contract/deposit_contract.dart';
import 'package:vshop/features/fund_receieve/domain/entities/fundreceived_contract_response.dart';
import 'package:vshop/gen/assets.gen.dart';
import 'package:vshop/lang/locale_keys.g.dart';

class FundReceivedContractItem extends StatelessWidget {
  final FundReceivedContract fundReceivedContract;
  const FundReceivedContractItem({
    required this.fundReceivedContract,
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
              context.goNamed(APP_PAGE.fundReceiveContractDetail.toName,
                  queryParameters: {
                    'fundReceived_id': fundReceivedContract.id.toString()
                  });
            },
            child: VShopCustomPadding(
              child: Stack(
                children: [
                  Column(children: [
                    VerticalSpaceDivider(33),
                    Center(
                      child: Text(
                        LocaleKeys
                                .fundiingreceivedcontract_fundingreceivedcontract
                                .tr() ??
                            'FundReceived Contract',
                        style: context.titleMedium,
                      ),
                    ),
                    VerticalSpaceDivider(12),
                    Center(
                      child: Text(
                        '${fundReceivedContract.id}',
                        style: context.labelMedium,
                      ),
                    ),
                    VerticalSpaceDivider(22),
                    _textItemRow(
                        context,
                        LocaleKeys.fundingreceivedcontract_committeename.tr() ??
                            'Committee Name',
                        '${context.isEn ? fundReceivedContract.committeeEmName : fundReceivedContract.committeeMmName}'),
                    VerticalSpaceDivider(16),
                    _textItemRow(
                        context,
                        LocaleKeys.fundingreceivedcontract_donorname.tr() ??
                            'Donor Name',
                        '${fundReceivedContract.donorName}'),
                    VerticalSpaceDivider(16),
                    _textItemRow(
                        context,
                        LocaleKeys.fundingreceivedcontract_noofmembers.tr() ??
                            'No Of Members',
                        '${fundReceivedContract.memberCount}'),
                    VerticalSpaceDivider(16),
                    _textItemRow(
                        context,
                        LocaleKeys.fundingreceivedcontract_amountforeachmember
                                .tr() ??
                            'Amount For Each Members',
                        fundReceivedContract.amountForEachMember!
                            .toCurrencyFormat(context)
                            .toCurrency(context)),
                    VerticalSpaceDivider(16),
                    _textItemRow(
                        context,
                        LocaleKeys
                                .fundingreceivedcontract_totalfundingreceivedamount
                                .tr() ??
                            'Total Funding Transfer Amount',
                        fundReceivedContract.handoverAmount!
                            .toCurrencyFormat(context)
                            .toCredit(context)),
                    VerticalSpaceDivider(16),
                    _textItemRow(
                        context,
                        LocaleKeys
                                .fundingreceivedcontract_totalfundingreceiveddate
                                .tr() ??
                            'Funding Transfer Date',
                        '${fundReceivedContract.handoverDate}'
                            .toDateTimeFormat(context)),
                    VerticalSpaceDivider(16),
                    _textItemRow(
                        context,
                        'Created Date',
                        fundReceivedContract.createdAt!
                            .toDateTimeFormat(context)),
                    VerticalSpaceDivider(16),
                    _textItemRow(context, 'Created By',
                        '${fundReceivedContract.transferedBy}'),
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
