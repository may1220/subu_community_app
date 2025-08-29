import 'dart:ffi';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/extension/currency_format.dart';
import 'package:vshop/core/extension/dynamic_extension.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/space_divider.dart';
import 'package:vshop/features/home/domain/entities/dashboard_entity.dart';
import 'package:vshop/lang/locale_keys.g.dart';

import '../../../../core/widget/vshop_padding_container.dart';

class HomeFinanceWidget extends StatelessWidget {
  final DashboardFinance? dashboardFinance;
  final String? loanContractId;
  const HomeFinanceWidget({
    Key? key,
    this.loanContractId,
    this.dashboardFinance,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return VShopCustomPadding(
      child: Row(children: [
        Expanded(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 40,
              child: Stack(
                children: [
                  Center(
                    child: Text(
                      LocaleKeys.home_financeCard_title.tr(),
                      style: context.vshopTitle,
                    ),
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    bottom: 0,
                    child: IconButton(
                      icon: const Icon(Icons.history),
                      onPressed: () {
                        context.go(APP_PAGE.transactionList.toPath);
                      },
                    ),
                  )
                ],
              ),
            ),
            _financeExpansionPanel(
                context: context,
                title: 'မတည်ရန်ပုံငွေ',
                total:
                    '${dashboardFinance?.fundedTotal.toCurrencyFormat(context)}',
                donors: dashboardFinance?.fundedAmount),
            _financeExpansionPanel(
                context: context,
                title: 'တည်ရှိရန်ပုံငွေ',
                total:
                    '${dashboardFinance?.currentTotal.toCurrencyFormat(context)}',
                donors: dashboardFinance?.currentAmount),
            VerticalSpaceDivider(8),
            Text(
              'လက်ဝယ်ရှိ',
              style: context.labelMedium?.copyWith(color: Colors.grey),
            ),
            _financeExpansionPanel(
                context: context,
                title: 'ငွေသားဖြင့်ရှိငွေ',
                total:
                    '${dashboardFinance?.cashTotal.toCurrencyFormat(context)}',
                donors: dashboardFinance?.cashAmount),
            _financeExpansionPanel(
                context: context,
                title: 'ပွိုင့်ဖြင့်ရှိငွေ',
                total:
                    '${dashboardFinance?.pointTotal.toCurrencyFormat(context)}',
                donors: dashboardFinance?.pointAmount,
                icon: Icons.paid_rounded),
            VerticalSpaceDivider(8),
            Text(
              'ပြင်ပရောက်',
              style: context.labelMedium?.copyWith(color: Colors.grey),
            ),
            _financeExpansionPanel(
                onTab: () {
                  if (loanContractId != null) {
                    context.goNamed(APP_PAGE.activeLoanContractDetail.toName,
                        queryParameters: {'loan_id': '$loanContractId'});
                  }
                },
                context: context,
                title: 'အဖွဲ့ဝင်များအား ထုတ်ချေးထားငွေ',
                total:
                    '${dashboardFinance?.memberPointsTotal.toCurrencyFormat(context)}',
                donors: dashboardFinance?.memberPoints,
                icon: Icons.paid_rounded),
            _financeExpansionPanel(
                onTab: () {
                  if (loanContractId != null) {
                    context.goNamed(APP_PAGE.activeLoanContractDetail.toName,
                        queryParameters: {'loan_id': '$loanContractId'});
                  }
                },
                context: context,
                title: 'အကြွေးရရန်ရှိ',
                total:
                    '${dashboardFinance?.arFromFarmerTotal.toCurrencyFormat(context)}',
                donors: dashboardFinance?.arFromFarmer,
                icon: Icons.paid_rounded),
          ],
        ))
      ]),
    );
  }

  Card _financeExpansionPanel(
      {required BuildContext context,
      title,
      total,
      List<DonorObject>? donors,
      icon = Icons.payments_outlined,
      onTab}) {
    return Card(
      child: ExpansionTile(
        onExpansionChanged: (bool value) {},
        childrenPadding: EdgeInsets.only(left: 64, right: 64, bottom: 16),
        title: InkWell(
          onTap: onTab,
          child:
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Expanded(
              child: Row(
                children: [
                  Icon(
                    icon,
                    color: context.colorScheme.primary,
                  ),
                  HorizontalSpaceDivider(8),
                  Expanded(
                    child: Text(
                      title,
                      style: context.bodySmall?.copyWith(
                        color: context.colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Text(
              total,
              style: context.labelLarge,
            )
          ]),
        ),
        children: [
          ...donors!.map((donor) {
            dynamic dynamicAmount = donor.amount;
            var amount =
                Dynamic.toDynamicCurrencyFormat(context, dynamicAmount);
            return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${donor.donorName}',
                    style: context.labelLarge,
                  ),
                  Text(
                    amount,
                    style: context.labelLarge,
                  )
                ]);
          }).toList()
        ],
      ),
    );
  }
}
