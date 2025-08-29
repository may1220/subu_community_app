import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:vshop/core/extension/currency_format.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/empty_search_widget.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_detail.dart';
import 'package:vshop/features/loan_contract/presentation/widgets/dotted_footer.dart';
import 'package:vshop/features/loan_contract/presentation/widgets/landed_member_item.dart';
import 'package:vshop/lang/locale_keys.g.dart';

class LoanContractDetailList extends StatelessWidget {
  final int? totalLendedPoint;
  final List<ContractDetail>? list;
  final Function(dynamic value)? onTabList;
  final Function()? onRefresh;
  final EmptyWidgetType errorWidgetType;
  final ScrollController? childScroller;
  final Widget? bottomPanel;
  const LoanContractDetailList({
    this.totalLendedPoint,
    required this.errorWidgetType,
    this.list,
    this.onRefresh,
    this.childScroller,
    this.bottomPanel,
    Key? key,
    this.onTabList,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    RefreshController _refreshController =
        RefreshController(initialRefresh: false);

    void _onRefresh() async {
      onRefresh == null ? () {} : onRefresh!();
      await Future.delayed(const Duration(milliseconds: 1000));
      _refreshController.refreshCompleted();
    }

    if (list!.isEmpty) {
      return SmartRefresher(
        enablePullDown: true,
        onRefresh: _onRefresh,
        controller: _refreshController,
        child: Center(
          child: EmptyWidget(
            type: errorWidgetType,
          ),
        ),
      );
    }

    return Column(
      children: [
        Divider(
          color: context.colorScheme.outline,
        ),
        Expanded(
          child: SmartRefresher(
            enablePullDown: true,
            onRefresh: _onRefresh,
            controller: _refreshController,
            child: ListView.builder(
                controller: childScroller,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: list!.length,
                itemBuilder: ((context, index) => LandedMemberItem(
                      onTab: (() {
                        onTabList == null ? null : onTabList!(list![index]);
                      }),
                      data: LandedMemberData(
                          list![index].member!.memberId,
                          list![index].member!.mmMemberName,
                          list![index].status!,
                          list![index].borrowedCreditPoint!),
                    ))),
          ),
        ),
        bottomPanel ??
            DottedFooterPanel(
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocaleKeys.loancontractdetail_total.tr(),
                      style: context.titleLarge!.toSemiBold,
                    ),
                    Text(
                      totalLendedPoint.toCurrencyFormat(context),
                      style: context.titleLarge!.toNormal,
                      textAlign: TextAlign.end,
                    ),
                  ]),
            )
      ],
    );
  }
}
