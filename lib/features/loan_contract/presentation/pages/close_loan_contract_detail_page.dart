import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/header_panel_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/widgets/lost_rate_widget.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/empty_search_widget.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_detail/loan_contract_detail_cubit.dart';
import 'package:vshop/lang/locale_keys.g.dart';

import '../widgets/loan_contract_detail_list.dart';

class CloseLoanContractDetail extends StatelessWidget {
  final String loanId;
  const CloseLoanContractDetail({Key? key, required this.loanId})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<LoanContractDetailCubit>()
            ..getLoanContractDetail(loanId, context),
        ),
      ],
      child: Scaffold(
        appBar: VShopAppBar(
          title: Text('ငွေချေးစာချုပ်', style: context.headline6),
          type: AppbarType.dialog,
        ),
        body: CloseLoanContractDetailBody(
          loanId: loanId,
        ),
      ),
    );
  }
}

class CloseLoanContractDetailBody extends StatelessWidget {
  const CloseLoanContractDetailBody({
    Key? key,
    required this.loanId,
  }) : super(key: key);

  final String loanId;

  @override
  Widget build(BuildContext context) {
    ValueNotifier<bool> showSearchNotifier = ValueNotifier(false);
    TextEditingController searchControlleer = TextEditingController();

    ScrollController _scrollController = ScrollController();
    double height = 164;
    bool isShrink() {
      return _scrollController.hasClients &&
          _scrollController.offset > (height - kToolbarHeight);
    }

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
              preferredSize: Size(MediaQuery.of(context).size.width, 8),
              child: Container(
                color: Theme.of(context).colorScheme.background,
                child: ValueListenableBuilder<bool>(
                  valueListenable: showSearchNotifier,
                  builder: (ctx, isVisible, child) {
                    return AnimatedOpacity(
                        duration: const Duration(
                          milliseconds: 500,
                        ),
                        opacity: isVisible ? 1 : 0,
                        child: isVisible
                            ? VShopCustomPadding(
                                child: VShopSearchForm(
                                withQr: true,
                                controller: searchControlleer,
                                onFieldSubmitted: (value) {
                                  _scrollController.animateTo(
                                    _scrollController.position.minScrollExtent,
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.fastOutSlowIn,
                                  );
                                  context
                                      .read<LoanContractDetailCubit>()
                                      .search(value);
                                },
                                onClearText: () {
                                  _scrollController.animateTo(
                                    _scrollController.position.minScrollExtent,
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.fastOutSlowIn,
                                  );
                                  context
                                      .read<LoanContractDetailCubit>()
                                      .clearSearch();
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
                                      context
                                          .read<LoanContractDetailCubit>()
                                          .search(value);
                                    }
                                  });
                                },
                              ))
                            : const SizedBox());
                  },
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
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      LocaleKeys.loancontractdetail_contractdate
                                          .tr(),
                                    ),
                                    VerticalSpaceDivider(12),
                                    Text(
                                      LocaleKeys.loancontractdetail_paybackdate
                                          .tr(),
                                    ),
                                    VerticalSpaceDivider(12),
                                    Text(
                                      LocaleKeys.loancontractdetail_member.tr(),
                                    ),
                                    VerticalSpaceDivider(12),
                                    BlocBuilder<LoanContractDetailCubit,
                                        LoanContractDetailState>(
                                      builder: (context, state) {
                                        return state.maybeWhen(
                                            success: ((data, list) {
                                              return data.lostRatePercent! > 0.0
                                                  ? Text(
                                                      LocaleKeys
                                                          .loancontractdetail_lostrate
                                                          .tr(),
                                                    )
                                                  : const SizedBox();
                                            }),
                                            searchSuccess: ((data, list) {
                                              return data.lostRatePercent! > 0.0
                                                  ? Text(
                                                      LocaleKeys
                                                          .loancontractdetail_lostrate
                                                          .tr(),
                                                    )
                                                  : const SizedBox();
                                            }),
                                            orElse: (() => const SizedBox()));
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              child: Center(
                                  child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    state.contractDate
                                        .toDateTimeFormat(context),
                                  ),
                                  VerticalSpaceDivider(12),
                                  Text(
                                    state.paybackDate.toDateTimeFormat(context),
                                  ),
                                  VerticalSpaceDivider(12),
                                  Text(
                                    state.membersCount ?? '',
                                  ),
                                  VerticalSpaceDivider(12),
                                  BlocBuilder<LoanContractDetailCubit,
                                      LoanContractDetailState>(
                                    builder: (context, state) {
                                      return state.maybeWhen(
                                          success: ((data, list) {
                                            return data.lostRatePercent! > 0.0
                                                ? LostRateWidget(
                                                    lostRate:
                                                        data.lostRatePercent!)
                                                : const SizedBox();
                                          }),
                                          searchSuccess: ((data, list) {
                                            return data.lostRatePercent! > 0.0
                                                ? LostRateWidget(
                                                    lostRate:
                                                        data.lostRatePercent!)
                                                : const SizedBox();
                                          }),
                                          orElse: (() => const SizedBox()));
                                    },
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
      body: BlocBuilder<LoanContractDetailCubit, LoanContractDetailState>(
        builder: (context, state) {
          return state.maybeWhen(
            success: (data, list) {
              return LoanContractDetailList(
                onTabList: (value) {
                  context.push(APP_PAGE.paidDetail.toPath, extra: value);
                },
                onRefresh: () => context
                    .read<LoanContractDetailCubit>()
                    .getLoanContractDetail(loanId, context),
                totalLendedPoint: data.lentCreditPoint,
                list: list,
                errorWidgetType: EmptyWidgetType.fetch,
              );
            },
            searchSuccess: (data, list) {
              return LoanContractDetailList(
                totalLendedPoint: data.lentCreditPoint,
                list: list,
                onTabList: (value) {
                  context.push(APP_PAGE.paidDetail.toPath, extra: value);
                },
                onRefresh: () => context
                    .read<LoanContractDetailCubit>()
                    .getLoanContractDetail(loanId, context),
                errorWidgetType: EmptyWidgetType.search,
              );
            },
            loading: () {
              return const Center(child: CircularProgressIndicator());
            },
            error: (failure) {
              return FailureErrorWidget(
                // onRefresh: () => context
                //     .read<LoanContractDetailCubit>()
                //     .getLoanContractDetail(loanId, context),
                failure: failure,
              );
            },
            orElse: () {
              return const SizedBox();
            },
          );
        },
      ),
    );
  }
}
