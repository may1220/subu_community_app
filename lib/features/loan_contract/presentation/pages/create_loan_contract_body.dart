import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:vshop/core/extension/currency_format.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/helper/cryptom.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/confirm_pin_dialog.dart';
import 'package:vshop/core/widget/empty_search_widget.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/loan_contract/data/models/request/create/create_contract_request_model.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_precreate_response.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/check_active_loan_contract/precreated_loan_contract_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/create_loan_contract/create_loan_contract_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_list/loan_contract_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/widgets/dotted_footer.dart';
import 'package:vshop/features/loan_contract/presentation/widgets/landed_member_item.dart';
import 'package:vshop/features/loan_contract/presentation/widgets/total_credit_row.dart';
import 'package:vshop/lang/locale_keys.g.dart';

class CreateLoanContractBody extends StatelessWidget {
  const CreateLoanContractBody({
    Key? key,
    required this.data,
  }) : super(key: key);

  final LoanContractPrecreateData data;

  @override
  Widget build(BuildContext context) {
    ValueNotifier<bool> showSearchNotifier = ValueNotifier(false);

    RefreshController _refreshController =
        RefreshController(initialRefresh: false);

    void _onRefresh() async {
      context.read<PrecreatedLoanContractCubit>().setup(data.members);
      // monitor network fetch
      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use refreshFailed()

      _refreshController.refreshCompleted();
    }

    ScrollController _scrollController = ScrollController();
    double height = 164;
    bool isShrink() {
      return _scrollController.hasClients &&
          _scrollController.offset > (height - kToolbarHeight);
    }

    var searchControlleer = TextEditingController();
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
            expandedHeight: 164,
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

                                  onSubmitted(context, value);
                                },
                                onClearText: () {
                                  _scrollController.animateTo(
                                    _scrollController.position.minScrollExtent,
                                    duration: const Duration(milliseconds: 300),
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
                                      onSubmitted(context, value);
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
              background: SafeArea(
                child: Column(
                  children: [
                    VerticalSpaceDivider(8),
                    Text(
                      "#New",
                      style: context.titleLarge!.toBold,
                    ),
                    VerticalSpaceDivider(16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              LocaleKeys.createloancontract_contractdate.tr(),
                            ),
                            VerticalSpaceDivider(12),
                            Text(
                              LocaleKeys.createloancontract_members.tr(),
                            ),
                            VerticalSpaceDivider(12),
                            Text(
                              LocaleKeys.createloancontract_walletbalance.tr(),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${data.contractDate}".toDateTimeFormat(context),
                            ),
                            VerticalSpaceDivider(12),
                            Text("${data.memberCount}"
                                .toCurrentLocaleNumString(context)),
                            VerticalSpaceDivider(12),
                            Text(data.totalPoints!
                                .toCurrencyFormat(context)
                                .toCredit(context)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ];
      },
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<PrecreatedLoanContractCubit,
                PrecreatedLoanContractState>(
              builder: (context, state) {
                return SmartRefresher(
                  enablePullDown: true,
                  onRefresh: _onRefresh,
                  controller: _refreshController,
                  child: state.maybeWhen(
                      searchSuccess: (memberList, searchedMemberList) {
                        if (searchedMemberList == null ||
                            searchedMemberList.isEmpty) {
                          return const EmptyWidget(
                            type: EmptyWidgetType.search,
                          );
                        }
                        return ListView.builder(
                            controller: _scrollController,
                            itemCount: searchedMemberList.length,
                            itemBuilder: ((context, index) => LandedMemberItem(
                                data: LandedMemberData(
                                    searchedMemberList[index].memberId!,
                                    searchedMemberList[index].mmName!,
                                    searchedMemberList[index].status!,
                                    searchedMemberList[index].loanAmount!))));
                      },
                      success: (memberList, list) {
                        if (list == null || list.isEmpty) {
                          return const EmptyWidget(
                            type: EmptyWidgetType.fetch,
                          );
                        }
                        return ListView.builder(
                            itemCount: list.length,
                            itemBuilder: ((context, index) => LandedMemberItem(
                                data: LandedMemberData(
                                    list[index].memberId!,
                                    list[index].mmName!,
                                    list[index].status!,
                                    list[index].loanAmount!))));
                      },
                      orElse: (() => const SizedBox())),
                );
              },
            ),
          ),
          DottedFooterPanel(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TotalCreditRow(
                    total: data.totalPoints!.toCurrencyFormat(context)),
                VerticalSpaceDivider(12),
                Row(
                  children: [
                    Expanded(
                        child: VShopThemeButton(
                      buttonType: ButtonType.text,
                      name: LocaleKeys.general_cancel.tr(),
                      onPressed: () {
                        context.pop();
                      },
                    )),
                    HorizontalSpaceDivider(8),
                    Expanded(
                        child: BlocListener<CreateLoanContractCubit,
                            CreateLoanContractState>(
                      listener: (context, state) {
                        state.when(
                            initial: () {},
                            loading: () {
                              showLoadingDialog(
                                  context, "Checking", 'Please Wait');
                            },
                            success: (success) {
                              context.pop();
                              context.pop();
                              context.read<LoanContractCubit>().getLoanList();

                              context.push(APP_PAGE.fullScreenDialog.toPath,
                                  extra: FullScreenDialogData(
                                      type: DialogType.success,
                                      title: LocaleKeys
                                              .createloancontract_success_
                                              .tr() ??
                                          'Loan Contract Created',
                                      body: LocaleKeys
                                              .createloancontract_success_
                                              .tr() ??
                                          'Loan Creation Successful'));
                            },
                            error: (error) {
                              context.pop();

                              context.push(APP_PAGE.fullScreenDialog.toPath,
                                  extra: FullScreenDialogData(
                                      type: DialogType.error,
                                      title: '${error.props.first}',
                                      body: '${error.props.last}'));
                            });
                      },
                      child: VShopThemeButton(
                        name: LocaleKeys.general_confirm.tr(),
                        onPressed: () async {
                          var pin = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                  fullscreenDialog: true,
                                  builder: ((context) {
                                    return ConfirmPINDialog(
                                      title: LocaleKeys
                                          .confirmwithpin_typeChairmanPinForLoanContract
                                          .tr(),
                                    );
                                  })));

                          if (pin != null) {
                            String encryptedPIN = await Cryptom.text(pin);
                            if (!context.mounted) {
                              return;
                            }
                            debugPrint(encryptedPIN);
                            debugPrint('${data.paybackDate}');

                            ///call create bloc
                            context
                                .read<CreateLoanContractCubit>()
                                .createLoanContract(CreateContractRequestModel(
                                    confirmPin: encryptedPIN,
                                    payBackDate: '${data.paybackDate}'));
                          }
                        },
                      ),
                    ))
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  void onSubmitted(BuildContext context, String value) {
    context.read<PrecreatedLoanContractCubit>().search(value);
  }

  void clearSearch(BuildContext context) {
    context.read<PrecreatedLoanContractCubit>().clearSearch();
  }
}
