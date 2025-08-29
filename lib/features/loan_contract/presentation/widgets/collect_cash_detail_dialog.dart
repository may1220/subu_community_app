import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/extension/currency_format.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/helper/cryptom.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/confirm_pin_dialog.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/loan_contract/data/models/request/collect_cash_request_model.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/collect_cash/collect_cash_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/collect_cash_detail/collect_cash_detail_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_detail/cubit/to_collect_cubit.dart';
import 'package:vshop/gen/assets.gen.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/lang/locale_keys.g.dart';

import '../cubit/loan_contract_detail/cubit/paid_cubit.dart';
import '../cubit/loan_contract_detail/cubit/to_transfer_cubit.dart';

class CollectCashDetailData {
  final String loanId, contractDetailId, mmMemberName, paybackDate, memberId;

  CollectCashDetailData(
      {required this.loanId,
      required this.contractDetailId,
      required this.mmMemberName,
      required this.paybackDate,
      required this.memberId});

  // final ContractDetail contractDetail;

  // final String loanId;
}

class CollectCashDetailDialog extends StatelessWidget {
  final CollectCashDetailData collectCashDetailData;
  const CollectCashDetailDialog(
      {super.key, required this.collectCashDetailData});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<CollectCashDetailCubit>()
            ..getCollectCashDetail(CollectCashParam(
                loanId: collectCashDetailData.loanId,
                loanDetailId: collectCashDetailData.contractDetailId)),
        ),
        BlocProvider(
          create: (context) => getIt<CollectCashCubit>(),
        ),
      ],
      child: Scaffold(
        appBar: VShopAppBar(
          title: Text(APP_PAGE.collectCashDetail.toTitle,
              style: context.headline6),
          type: AppbarType.dialog,
        ),
        body:
            CollectCashDetailBody(collectCashDetailData: collectCashDetailData),
      ),
    );
  }
}

class CollectCashDetailBody extends StatelessWidget {
  final CollectCashDetailData collectCashDetailData;

  const CollectCashDetailBody({Key? key, required this.collectCashDetailData})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocListener<CollectCashCubit, CollectCashState>(
      listener: (context, state) {
        state.maybeWhen(
            loading: () {
              showLoadingDialog(context, 'Collecting Cash', 'Please wait');
            },
            success: (response) {
              context.pop();
              context.pop();
              context.read<ToTransferCubit>().toTransferLoanDetail(
                    collectCashDetailData.loanId,
                  );
              context
                  .read<ToCollectCubit>()
                  .toCollectLoanDetail(collectCashDetailData.loanId);
              context.read<PaidCubit>().paidLoanDetail(
                    collectCashDetailData.loanId,
                  );
              context.push(APP_PAGE.fullScreenDialog.toPath,
                  extra: FullScreenDialogData(
                      type: DialogType.success,
                      title: 'Complete',
                      body: 'Successful cash collection'));
            },
            error: (failure) {
              context.pop();
              context.push(APP_PAGE.fullScreenDialog.toPath,
                  extra: FullScreenDialogData(
                      type: DialogType.error,
                      title: '${failure.props.first}',
                      body: '${failure.props.last}'));
            },
            orElse: () {});
      },
      child: BlocBuilder<CollectCashDetailCubit, CollectCashDetailState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => const Center(
              child: CircularProgressIndicator(),
            ),
            success: (response) {
              return VShopCustomPadding(
                child: Stack(children: [
                  Column(
                    children: [
                      VShopCustomPadding(
                        child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '#${collectCashDetailData.memberId}',
                                      style: context.titleSmall!.toBold,
                                    ),
                                    Text(
                                      DateTime.now()
                                          .toIso8601String()
                                          .toDateTimeFormat(context),
                                      style: context.bodySmall,
                                    ),
                                    VerticalSpaceDivider(18),
                                    Text(
                                      collectCashDetailData.mmMemberName,
                                      style: context.titleLarge!.toSemiBold,
                                    ),
                                    VerticalSpaceDivider(10),
                                    Text(
                                      '${LocaleKeys.home_loancontractCard_cashcollectiondate.tr()} : ${collectCashDetailData.paybackDate.toDateFormat(context)}',
                                      style: context.bodySmall,
                                    )
                                  ],
                                ),
                              ),
                              Assets.images.badge.image(height: 85)
                            ]),
                      ),
                      VShopCustomPadding(
                        child: Column(children: [
                          VerticalSpaceDivider(36),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(LocaleKeys.collectcash_lend.tr()),
                              Text(response.lentCreditPoint!
                                  .toCurrencyFormat(context))
                            ],
                          ),
                          VerticalSpaceDivider(36),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(LocaleKeys.collectcash_remaininwallet.tr()),
                              Text(response.remainingBalance
                                  .toCurrencyFormat(context))
                            ],
                          ),
                          VerticalSpaceDivider(24),
                          const Divider(),
                          VerticalSpaceDivider(24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(LocaleKeys.collectcash_cashtocollect.tr()),
                              Text(response.cashToCollect
                                  .toCurrencyFormat(context))
                            ],
                          ),
                          VerticalSpaceDivider(36),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(LocaleKeys.collectcash_returntowallet.tr()),
                              Text(response.remainingBalance!
                                  .toCurrencyFormat(context))
                            ],
                          ),
                          VerticalSpaceDivider(55),
                        ]),
                      )
                    ],
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: VShopThemeButton(
                        onPressed: (() async {
                          var pin = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                  fullscreenDialog: true,
                                  builder: ((context) {
                                    return ConfirmPINDialog(
                                      title: LocaleKeys
                                          .confirmwithpin_typeChairmanPinForCashCollection
                                          .tr(),
                                    );
                                  })));

                          if (pin != null) {
                            String encryptedPIN = await Cryptom.text(pin);
                            if (!context.mounted) {
                              return;
                            }
                            context.read<CollectCashCubit>().collectCash(
                                CollectCashParam(
                                    loanId: collectCashDetailData.loanId,
                                    loanDetailId:
                                        collectCashDetailData.contractDetailId),
                                CollectCashRequestModel(
                                    confirmPin: encryptedPIN));
                          }
                        }),
                        name: 'ငွေလက်ခံရရှိပါပြီ'),
                  ),
                  VerticalSpaceDivider(16)
                ]),
              );
            },
            error: (failure) {
              return FailureErrorWidget(failure: failure);
            },
            orElse: () {
              return const Center(child: Text("Something Wrong"));
            },
          );
        },
      ),
    );
  }
}
