import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/empty_search_widget.dart';
import 'package:vshop/core/widget/error_widget.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_detail/cubit/to_collect_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/widgets/collect_cash_detail_dialog.dart';

import '../../domain/entities/loan_contract_detail.dart';
import '../widgets/loan_contract_detail_list.dart';

class ToCollectLoanContractPage extends StatelessWidget {
  final String loanId;

  const ToCollectLoanContractPage({
    Key? key,
    required this.loanId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ToCollectCubit, ToCollectState>(
      builder: (context, state) {
        return state.maybeWhen(
          searchSuccess: (data, contractDetail) {
            return LoanContractDetailList(
              onRefresh: () =>
                  context.read<ToCollectCubit>().toCollectLoanDetail(loanId),
              onTabList: (value) {
                if (value is ContractDetail) {
                  context.push(APP_PAGE.collectCashDetail.toPath,
                      extra: CollectCashDetailData(
                        loanId: loanId,
                        contractDetailId: value.id!,
                        memberId: value.member!.memberId,
                        mmMemberName: value.member!.mmMemberName,
                        paybackDate: value.paybackDate!,
                      ));
                }
              },
              totalLendedPoint: data.lentCreditPoint,
              list: contractDetail,
              errorWidgetType: EmptyWidgetType.search,
            );
          },
          success: (data, list) {
            return LoanContractDetailList(
              onRefresh: () =>
                  context.read<ToCollectCubit>().toCollectLoanDetail(loanId),
              onTabList: (value) {
                if (value is ContractDetail) {
                  context.push(APP_PAGE.collectCashDetail.toPath,
                      extra: CollectCashDetailData(
                        loanId: loanId,
                        contractDetailId: value.id!,
                        memberId: value.member!.memberId,
                        mmMemberName: value.member!.mmMemberName,
                        paybackDate: value.paybackDate!,
                      ));
                }
              },
              totalLendedPoint: data.lentCreditPoint,
              list: list,
              errorWidgetType: EmptyWidgetType.fetch,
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
    );
  }
}
