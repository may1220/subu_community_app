import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:vshop/core/extension/currency_format.dart';
import 'package:vshop/core/utils/access_function.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/error_widget.dart';
import 'package:vshop/core/widget/space_divider.dart';
import 'package:vshop/core/widget/vshop_padding_container.dart';
import 'package:vshop/features/home/domain/entities/dashboard_entity.dart';
import 'package:vshop/features/home/presentation/cubit/home_cubit.dart';
import 'package:vshop/features/home/presentation/widgets/home_finance_widget.dart';
import 'package:vshop/features/home/presentation/widgets/home_member_widget.dart';
import 'package:vshop/lang/locale_keys.g.dart';
import 'home_contract_widget.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    RefreshController _refreshController =
        RefreshController(initialRefresh: false);
    void _onRefresh() async {
      // monitor network fetch
      context.read<HomeCubit>().getDashboardData();

      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use refreshFailed()
      _refreshController.refreshCompleted();
    }

    return Center(
      child: LayoutBuilder(builder: (context, constraint) {
        return BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            return state.maybeWhen(
                success: (dashboardEntity) {
                  /// mobile layout
                  if (constraint.isMobile) {
                    return ScrollConfiguration(
                      behavior: ScrollConfiguration.of(context)
                          .copyWith(scrollbars: false),
                      child: SmartRefresher(
                        enablePullDown: true,
                        // enablePullUp: true,
                        onRefresh: _onRefresh,
                        // onLoading: _onLoading,
                        controller: _refreshController,
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              (dashboardEntity.isTimeToCollectCash!)
                                  ? Container(
                                      color: AppColors.informationColor,
                                      child: VShopCustomPadding(
                                        child: Row(
                                          children: [
                                            Icon(Icons.timelapse,
                                                color: context
                                                    .colors.onInverseSurface),
                                            HorizontalSpaceDivider(16),
                                            Expanded(
                                              child: Text(
                                                LocaleKeys
                                                    .home_timetocollectcash
                                                    .tr(),
                                                style: context.titleMedium!
                                                    .toColor(
                                                        color: context.colors
                                                            .onInverseSurface),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  : const SizedBox(),
                              ..._bodyItemWidgets(context, dashboardEntity),
                              Center(
                                child: VShopCustomPadding(
                                  child: InkWell(
                                    onTap: () async {
                                      await makePhoneCall(
                                          dashboardEntity.csPhoneNo ??
                                              Constants.hotLineNumber);
                                    },
                                    child: RichText(
                                      text: TextSpan(
                                        text: LocaleKeys.home_needhelpcall.tr(),
                                        style: context.labelMedium,
                                        children: [
                                          TextSpan(
                                            text:
                                                ' ${dashboardEntity.csPhoneNo ?? Constants.hotLineNumber}',
                                            style: context.titleMedium,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 42,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }

                  /// tablet or desktop layout
                  else {
                    return Column(
                      children: [
                        Expanded(
                          child: GridView(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                mainAxisExtent: 200,
                                crossAxisCount: max(
                                    1, (constraint.maxWidth ~/ 400).toInt()),
                              ),
                              children:
                                  _bodyItemWidgets(context, dashboardEntity)),
                        ),
                        Center(
                          child: VShopCustomPadding(
                            child: InkWell(
                              onTap: () async {
                                await makePhoneCall(dashboardEntity.csPhoneNo ??
                                    Constants.hotLineNumber);
                              },
                              child: RichText(
                                text: TextSpan(
                                  text: LocaleKeys.home_needhelpcall.tr(),
                                  style: context.labelMedium,
                                  children: [
                                    TextSpan(
                                      text:
                                          ' ${dashboardEntity.csPhoneNo ?? Constants.hotLineNumber}',
                                      style: context.titleMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 42,
                        ),
                      ],
                    );
                  }
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (failure) => FailureErrorWidget(failure: failure),
                orElse: () => const SizedBox());
          },
        );
      }),
    );
  }

  List<Widget> _bodyItemWidgets(
    BuildContext context,
    DashboardEntity dashboardEntity,
  ) {
    return [
      HomeFinanceWidget(
        dashboardFinance: dashboardEntity.finance,
        loanContractId: dashboardEntity.loan?.loanContractId,
      ),
      HomeMemberWidget(
        active: dashboardEntity.member?.active,
        inactive: dashboardEntity.member?.inactive,
        unverified: dashboardEntity.member?.unverified,
        total: dashboardEntity.member?.total,
        male: dashboardEntity.member?.male,
        female: dashboardEntity.member?.female,
      ),
      HomeContractWidget(
        title: LocaleKeys.home_fundingreceivedCard_title.tr(),
        leadingTitle: context.isEn ? 'MMK' : 'ကျပ်',
        dateCaption:
            '${LocaleKeys.home_fundingreceivedCard_lastfundeddate.tr()} :',
        leadingSubtitle:
            '${dashboardEntity.finance?.fundedTotal.toCurrencyFormat(context)}',
        onClick: () => context.go(APP_PAGE.fundReceiveContract.toPath),
      ),
      HomeContractWidget(
        title: LocaleKeys.home_depositcontractCard_title.tr(),
        leadingTitle: LocaleKeys.home_depositcontractCard_times.tr(),
        date: dashboardEntity.deposit?.nextDepositDate,
        dateCaption:
            '${LocaleKeys.home_depositcontractCard_nextdepositdate.tr()} :',
        leadingSubtitle: '${dashboardEntity.deposit?.depositCount ?? 0}',
        onClick: () => context.go(APP_PAGE.depositContract.toPath),
      ),
      HomeContractWidget(
        title: LocaleKeys.home_loancontractCard_title.tr(),
        leadingTitle: LocaleKeys.home_loancontractCard_lostrate.tr(),
        leadingSubtitle:
            '${dashboardEntity.loan?.lostRate?.toStringAsFixed(1) ?? 0}%',
        date: dashboardEntity.loan?.cashCollectionDate,
        dateCaption:
            '${LocaleKeys.home_loancontractCard_cashcollectiondate.tr()} :',
        onClick: () => context.go(APP_PAGE.loanContract.toPath),
      ),
      HomeContractWidget(
        title: 'အဝယ်ဘောင်ချာများ',
        leadingTitle: 'အကြိမ်ရေ',
        leadingSubtitle: '-',
        onClick: () => context.go(APP_PAGE.orders.toPath),
      ),
      const SizedBox(
        height: 16,
      ),
    ];
  }
}
