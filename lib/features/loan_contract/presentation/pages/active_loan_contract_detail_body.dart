import 'package:badges/badges.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/qr_scanner_page.dart';
import 'package:vshop/core/widget/space_divider.dart';
import 'package:vshop/core/widget/vshop_padding_container.dart';
import 'package:vshop/core/widget/vshop_search_widget.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/header_panel_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_detail/cubit/paid_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_detail/cubit/to_transfer_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/pages/paid_loan_contract_tab.dart';
import 'package:vshop/features/loan_contract/presentation/pages/to_collect_loan_contract_tab.dart';
import 'package:vshop/features/loan_contract/presentation/pages/to_transfer_loan_contract_tab.dart';
import 'package:vshop/lang/locale_keys.g.dart';
import 'package:badges/badges.dart' as badges;

import '../cubit/loan_contract_detail/cubit/to_collect_cubit.dart';

class ActiveLoanContractDetailBody extends StatelessWidget {
  final String loanId;

  const ActiveLoanContractDetailBody({
    Key? key,
    required this.loanId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ValueNotifier<bool> showSearchNotifier = ValueNotifier(false);
    TextEditingController searchControlleer = TextEditingController();
    ScrollController _scrollController = ScrollController();
    double height = 120;
    bool isShrink() {
      return _scrollController.hasClients &&
          _scrollController.offset > (height - kToolbarHeight);
    }

    return DefaultTabController(
      initialIndex: 0,
      length: 3,
      child: Builder(builder: (context) {
        final TabController? tabController = DefaultTabController.of(context);

        return NestedScrollView(
          controller: _scrollController
            ..addListener(() {
              if (isShrink()) {
                showSearchNotifier.value = true;
              } else {
                showSearchNotifier.value = false;
              }
            }),
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                surfaceTintColor: Theme.of(context).colorScheme.background,
                automaticallyImplyLeading: false,
                elevation: 0,
                pinned: true,
                expandedHeight: 180,
                bottom: PreferredSize(
                  preferredSize: Size(MediaQuery.of(context).size.width, 52),
                  child: Container(
                    color: Theme.of(context).colorScheme.background,
                    child: Column(
                      children: [
                        BlocBuilder<HeaderPanelCubit, HeaderPanelState>(
                          builder: (context, state) {
                            return TabBar(
                              labelColor:
                                  Theme.of(context).colorScheme.onBackground,
                              tabs: [
                                badges.Badge(
                                  showBadge: (state.toTransferCount ?? 0) > 0
                                      ? true
                                      : false,
                                  position:
                                      BadgePosition.topEnd(end: -20, top: 0),
                                  badgeContent: Text(
                                    '${state.toTransferCount ?? ''}',
                                    style: context.labelMedium!.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                  child: Tab(
                                    child: Text(
                                      'လွှဲရန်',
                                      style: context.bodyMedium,
                                    ),
                                  ),
                                ),
                                badges.Badge(
                                  showBadge: (state.toCollectCount ?? 0) > 0
                                      ? true
                                      : false,
                                  position:
                                      BadgePosition.topEnd(end: -20, top: 0),
                                  badgeContent: Text(
                                    '${state.toCollectCount ?? ''}',
                                    style: context.labelMedium!.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                  child: Tab(
                                    child: Text(
                                      'ငွေကောက်ရန်',
                                      style: context.bodyMedium,
                                    ),
                                  ),
                                ),
                                badges.Badge(
                                  showBadge:
                                      (state.paidCount ?? 0) > 0 ? true : false,
                                  position:
                                      BadgePosition.topEnd(end: -20, top: 0),
                                  badgeContent: Text(
                                    '${state.paidCount ?? ''}',
                                    style: context.labelMedium!
                                        .toColor(color: Colors.white),
                                  ),
                                  child: Tab(
                                    child: Text(
                                      'လက်ခံပြီး',
                                      style: context.bodyMedium,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        ValueListenableBuilder<bool>(
                          valueListenable: showSearchNotifier,
                          builder: (ctx, isVisible, child) {
                            return AnimatedOpacity(
                                duration: const Duration(
                                  milliseconds: 200,
                                ),
                                opacity: isVisible ? 1 : 0,
                                child: SizedBox(
                                  height: isVisible ? 60 : 0,
                                  child: VShopCustomPadding(
                                      child: VShopSearchForm(
                                    withQr: true,
                                    controller: searchControlleer,
                                    onFieldSubmitted: (value) {
                                      _scrollController.animateTo(
                                        _scrollController
                                            .position.minScrollExtent,
                                        duration:
                                            const Duration(milliseconds: 300),
                                        curve: Curves.fastOutSlowIn,
                                      );

                                      onSubmitted(
                                          tabController, context, value);
                                    },
                                    onClearText: () {
                                      _scrollController.animateTo(
                                        _scrollController
                                            .position.minScrollExtent,
                                        duration:
                                            const Duration(milliseconds: 300),
                                        curve: Curves.fastOutSlowIn,
                                      );
                                      clearSearch(context);
                                    },
                                    onQRButtonClick: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              fullscreenDialog: true,
                                              builder: (_) {
                                                return const QRScannerPage(
                                                    pushFromSearch: true);
                                              })).then((value) {
                                        if (value != null) {
                                          searchControlleer.text = value;

                                          onSubmitted(
                                              tabController, context, value);
                                        }
                                      });
                                    },
                                  )),
                                ));
                          },
                        )
                      ],
                    ),
                  ),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  collapseMode: CollapseMode.parallax,
                  background: BlocBuilder<HeaderPanelCubit, HeaderPanelState>(
                    builder: (context, state) {
                      return SafeArea(
                        child: Column(
                          children: [
                            Text(
                              '#${state.refID ?? ''}',
                              style: context.titleMedium,
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Center(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          LocaleKeys
                                              .loancontractdetail_contractdate
                                              .tr(),
                                        ),
                                        VerticalSpaceDivider(12),
                                        Text(
                                          LocaleKeys
                                              .loancontractdetail_paybackdate
                                              .tr(),
                                        ),
                                        VerticalSpaceDivider(12),
                                        Text(
                                          LocaleKeys.loancontractdetail_member
                                              .tr(),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Center(
                                      child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        state.contractDate
                                            .toDateTimeFormat(context),
                                      ),
                                      VerticalSpaceDivider(12),
                                      Text(
                                        state.paybackDate
                                            .toDateTimeFormat(context),
                                      ),
                                      VerticalSpaceDivider(12),
                                      Text(
                                        state.membersCount ?? '',
                                      ),
                                    ],
                                  )),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ];
          },
          body: TabBarView(
            children: [
              ToTransferLoanContractPage(
                loanId: loanId,
              ),
              ToCollectLoanContractPage(
                loanId: loanId,
              ),
              PaidLoanContractPage(
                loanId: loanId,
              )
            ],
          ),
        );
      }),
    );
  }

  void clearSearch(BuildContext context) {
    context.read<ToTransferCubit>().clearSearch();
    context.read<ToCollectCubit>().clearSearch();
    context.read<PaidCubit>().clearSearch();
  }

  void onSubmitted(
      TabController? tabController, BuildContext context, String value) {
    if (tabController!.index == 0) {
      context.read<ToTransferCubit>().search(value);
    } else if (tabController.index == 1) {
      context.read<ToCollectCubit>().search(value);
    } else if (tabController.index == 2) {
      context.read<PaidCubit>().search(value);
    }
  }
}
