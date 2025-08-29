import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/extension/currency_format.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/helper/cryptom.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_detail/cubit/to_collect_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_detail/cubit/to_transfer_cubit.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/confirm_pin_dialog.dart';
import 'package:vshop/core/widget/fullscreen_page.dart';
import 'package:vshop/core/widget/loading_dialog.dart';
import 'package:vshop/core/widget/space_divider.dart';
import 'package:vshop/core/widget/theme_button.dart';
import 'package:vshop/core/widget/vshop_appbar.dart';
import 'package:vshop/core/widget/vshop_padding_container.dart';
import 'package:vshop/features/loan_contract/data/models/request/transfer_request_model.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_detail.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/transfer_credit/transfer_credit_cubit.dart';
import 'package:vshop/gen/assets.gen.dart';
import 'package:vshop/lang/locale_keys.g.dart';

import '../cubit/loan_contract_detail/cubit/paid_cubit.dart';

class TransferDetailData {
  final ContractDetail contractDetail;
  final String loanId;

  TransferDetailData(this.contractDetail, this.loanId);
}

class TransferDetailDialog extends StatelessWidget {
  final TransferDetailData transferDetailData;
  const TransferDetailDialog({
    super.key,
    required this.transferDetailData,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<TransferCreditCubit>(),
      child: Scaffold(
          appBar: VShopAppBar(
            title: Text(APP_PAGE.transferCreditPoint.toTitle,
                style: context.theme.appBarTheme.titleTextStyle),
            type: AppbarType.dialog,
          ),
          body: TransferDetailBody(transferDetailData: transferDetailData)),
    );
  }
}

class TransferDetailBody extends StatelessWidget {
  const TransferDetailBody({
    Key? key,
    required this.transferDetailData,
  }) : super(key: key);

  final TransferDetailData transferDetailData;

  @override
  Widget build(BuildContext context) {
    return BlocListener<TransferCreditCubit, TransferCreditState>(
      listener: (context, state) {
        state.maybeWhen(
            success: (response) {
              context.pop();
              context.pop();
              context
                  .read<ToTransferCubit>()
                  .toTransferLoanDetail(transferDetailData.loanId);
              context
                  .read<ToCollectCubit>()
                  .toCollectLoanDetail(transferDetailData.loanId);
              context
                  .read<PaidCubit>()
                  .paidLoanDetail(transferDetailData.loanId);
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
      child: VShopCustomPadding(
        child: Column(children: [
          Expanded(
            child: Column(
              children: [
                VShopCustomPadding(
                  child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '#${transferDetailData.contractDetail.member!.memberId}',
                              style: context.titleSmall!.toBold,
                            ),
                            Text(
                              DateTime.now()
                                  .toIso8601String()
                                  .toDateFormat(context),
                              style: context.bodySmall,
                            ),
                            VerticalSpaceDivider(18),
                            Text(
                              transferDetailData
                                  .contractDetail.member!.mmMemberName,
                              style: context.titleLarge!.toSemiBold,
                            ),
                            Text(
                              '${LocaleKeys.loancontractdetail_paybackdate.tr()}  ${transferDetailData.contractDetail.paybackDate!.toDateFormat(context)}',
                              style: context.bodySmall,
                            )
                          ],
                        ),
                        Assets.images.badge.image(height: 85)
                      ]),
                ),
                Expanded(
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                      Text(
                        LocaleKeys.transfer_pointToMember.tr(namedArgs: {
                          'member_name': transferDetailData
                              .contractDetail.member!.mmMemberName
                        }),
                        textAlign: TextAlign.center,
                        style: context.bodyMedium,
                      ),
                      VerticalSpaceDivider(32),
                      Text(
                        transferDetailData.contractDetail.borrowedCreditPoint!
                            .toCurrencyFormat(context),
                        style: context.displaySmall!.toBold,
                      ),
                    ]))
              ],
            ),
          ),
          VShopThemeButton(
              onPressed: (() async {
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

                  context.read<TransferCreditCubit>().transferToOneMember(
                      TransferCreditRequestModel(
                          loanId: transferDetailData.loanId,
                          confirmPin: encryptedPIN,
                          memberId:
                              transferDetailData.contractDetail.member!.id));
                }
              }),
              name: LocaleKeys.general_transfer.tr()),
          VerticalSpaceDivider(16)
        ]),
      ),
    );
  }
}
