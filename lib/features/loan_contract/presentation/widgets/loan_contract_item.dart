import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/extension/currency_format.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_list.dart';
import 'package:vshop/features/loan_contract/presentation/widgets/lost_rate_widget.dart';
import 'package:vshop/gen/assets.gen.dart';
import 'package:vshop/lang/locale_keys.g.dart';
import 'placed_holder_widget.dart';

class LoanContractItem extends StatelessWidget {
  final Function()? onTab;
  final LoanContract loanContract;
  const LoanContractItem({super.key, this.onTab, required this.loanContract});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(right: 16),
        child: Card(
          elevation: 2,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              if (loanContract.isClosed!) {
                context.goNamed(APP_PAGE.closedLoanContractDetail.toName,
                    queryParameters: {'loan_id': '${loanContract.id}'});
              } else {
                context.goNamed(APP_PAGE.activeLoanContractDetail.toName,
                    queryParameters: {'loan_id': '${loanContract.id}'});
              }
            },
            child: VShopCustomPadding(
              child: Column(children: [
                VerticalSpaceDivider(33),
                Center(
                  child: Text(
                    LocaleKeys.loancontract_title.tr(),
                    style: context.titleMedium,
                  ),
                ),
                VerticalSpaceDivider(12),
                Center(
                  child: Text(
                    '${loanContract.loanId}',
                    style: context.labelMedium,
                  ),
                ),
                Spacer(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        LocaleKeys.loancontract_contractdate.tr(),
                        style: context.bodyMedium,
                      ),
                    ),
                    HorizontalSpaceDivider(8),
                    Expanded(
                      child: Text(
                        loanContract.contractDate!.toDateTimeFormat(context),
                        style: context.bodyMedium,
                        // overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                      ),
                    )
                  ],
                ),
                VerticalSpaceDivider(16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        LocaleKeys.loancontract_paybackdate.tr(),
                        style: context.bodyMedium,
                      ),
                    ),
                    HorizontalSpaceDivider(8),
                    Expanded(
                      child: Text(
                        loanContract.payBackDate!.toDateTimeFormat(context),
                        // overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                        style: context.bodyMedium,
                      ),
                    )
                  ],
                ),
                VerticalSpaceDivider(16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocaleKeys.loancontract_member.tr(),
                      style: context.bodyMedium,
                    ),
                    Text(
                      '${loanContract.memberCount}'
                          .toCurrentLocaleNumString(context),
                      style: context.bodyMedium,
                    )
                  ],
                ),
                (loanContract.lostRate != null && loanContract.lostRate! != 0)
                    ? Column(
                        children: [
                          VerticalSpaceDivider(16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                LocaleKeys.loancontractdetail_lostrate.tr(),
                                style: context.bodyMedium,
                              ),
                              LostRateWidget(lostRate: loanContract.lostRate!)
                            ],
                          ),
                        ],
                      )
                    : const SizedBox(),
                Spacer(),
                PlaceHolderItemWidget(),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(),
                    Row(
                      children: [
                        Text(
                          '${LocaleKeys.loancontractdetail_total.tr()} - ',
                          style: context.titleLarge!.toMedium,
                        ),
                        Text(
                          loanContract.lentCreditPoint!
                              .toCurrencyFormat(context),
                          style: context.titleLarge!.toMedium,
                        ),
                      ],
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    loanContract.isClosed!
                        ? Assets.images.paid.image(width: 80, height: 80)
                        : const SizedBox(),
                    SizedBox(
                        child: Assets.images.sign.image(width: 60, height: 80))
                  ],
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(),
                    Text(
                      'အသေးစိတ်ကြည့်ရန် >>',
                      style: context.bodyLarge!.toMedium,
                    )
                  ],
                ),
                VerticalSpaceDivider(16),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
