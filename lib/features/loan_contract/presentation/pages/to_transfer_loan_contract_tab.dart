import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/extension/currency_format.dart';
import 'package:vshop/core/utils/helper/cryptom.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_detail/cubit/to_transfer_cubit.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/confirm_pin_dialog.dart';
import 'package:vshop/core/widget/empty_search_widget.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/loan_contract/data/models/request/transfer_request_model.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/transfer_credit/transfer_credit_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/widgets/dotted_footer.dart';
import 'package:vshop/features/loan_contract/presentation/widgets/transfer_detail_dialog.dart';
import 'package:vshop/lang/locale_keys.g.dart';

import '../cubit/loan_contract_detail/cubit/paid_cubit.dart';
import '../cubit/loan_contract_detail/cubit/to_collect_cubit.dart';
import '../widgets/loan_contract_detail_list.dart';

class ToTransferLoanContractPage extends StatelessWidget {
  final String loanId;

  const ToTransferLoanContractPage({
    Key? key,
    required this.loanId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocListener<TransferCreditCubit, TransferCreditState>(
      listener: (context, state) {
        state.maybeWhen(
            success: (response) {
              context.pop();
              context.read<ToTransferCubit>().toTransferLoanDetail(loanId);
              context.read<ToCollectCubit>().toCollectLoanDetail(loanId);
              context.read<PaidCubit>().paidLoanDetail(
                    loanId,
                  );
              context.push(APP_PAGE.fullScreenDialog.toPath,
                  extra: FullScreenDialogData(
                      type: DialogType.success,
                      title: LocaleKeys.success_title.tr() ?? 'Complete',
                      body: 'Transfer Success'));
            },
            loading: () {
              showLoadingDialog(context, "Transfer", 'Please Wait');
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
      child: BlocBuilder<ToTransferCubit, ToTransferState>(
        builder: (context, state) {
          return state.maybeWhen(
            searchSuccess: (data, contractDetail) {
              return LoanContractDetailList(
                onRefresh: () => context
                    .read<ToTransferCubit>()
                    .toTransferLoanDetail(loanId),
                onTabList: (value) => context.push(
                    APP_PAGE.transferCreditPoint.toPath,
                    extra: TransferDetailData(value, loanId)),
                totalLendedPoint: data.lentCreditPoint,
                list: contractDetail,
                errorWidgetType: EmptyWidgetType.search,
              );
            },
            success: (data, list) {
              return LoanContractDetailList(
                onRefresh: () => context
                    .read<ToTransferCubit>()
                    .toTransferLoanDetail(loanId),
                onTabList: (value) => context.push(
                    APP_PAGE.transferCreditPoint.toPath,
                    extra: TransferDetailData(value, loanId)),
                totalLendedPoint: data.lentCreditPoint,
                list: list,
                errorWidgetType: EmptyWidgetType.fetch,
                bottomPanel: DottedFooterPanel(
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                            child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              LocaleKeys.loancontractdetail_total.tr(),
                              style: context.titleLarge!.toSemiBold,
                            ),
                            Text(
                              data.lentCreditPoint!.toCurrencyFormat(context),
                              style: context.titleLarge!.toNormal,
                              textAlign: TextAlign.end,
                            ),
                          ],
                        )),
                        HorizontalSpaceDivider(8),
                        Expanded(
                            child: VShopThemeButton(
                          name: LocaleKeys.general_transferall.tr(),
                          onPressed: () async {
                            var pin = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                    fullscreenDialog: true,
                                    builder: ((context) {
                                      return ConfirmPINDialog(
                                        title: LocaleKeys
                                            .confirmwithpin_typeChairmanPinForTransferPoints
                                            .tr(),
                                      );
                                    })));

                            if (pin != null) {
                              String encryptedPIN = await Cryptom.text(pin);

                              context
                                  .read<TransferCreditCubit>()
                                  .transferToAllMember(
                                      TransferCreditRequestModel(
                                          loanId: loanId,
                                          confirmPin: encryptedPIN));
                            }
                          },
                        )),
                      ]),
                ),
              );
            },
            loading: () {
              return const Center(child: CircularProgressIndicator());
            },
            error: (failure) {
              return FailureErrorWidget(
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
