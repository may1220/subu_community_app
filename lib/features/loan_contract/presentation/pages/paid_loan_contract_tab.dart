import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/empty_search_widget.dart';
import 'package:vshop/core/widget/error_widget.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_detail/cubit/paid_cubit.dart';

import '../widgets/loan_contract_detail_list.dart';

class PaidLoanContractPage extends StatelessWidget {
  final String loanId;

  const PaidLoanContractPage({
    Key? key,
    required this.loanId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaidCubit, PaidState>(
      builder: (context, state) {
        return state.maybeWhen(
          searchSuccess: (data, contractDetail) {
            return LoanContractDetailList(
              totalLendedPoint: data.lentCreditPoint,
              list: contractDetail,
              errorWidgetType: EmptyWidgetType.search,
              onRefresh: () => context.read<PaidCubit>().paidLoanDetail(
                    loanId,
                  ),
              onTabList: (value) =>
                  context.push(APP_PAGE.paidDetail.toPath, extra: value),
            );
          },
          success: (data, list) {
            return LoanContractDetailList(
              totalLendedPoint: data.lentCreditPoint,
              list: list,
              errorWidgetType: EmptyWidgetType.fetch,
              onRefresh: () => context.read<PaidCubit>().paidLoanDetail(
                    loanId,
                  ),
              onTabList: (value) =>
                  context.push(APP_PAGE.paidDetail.toPath, extra: value),
            );
          },
          loading: () {
            return Center(child: CircularProgressIndicator());
          },
          error: (failure) {
            return FailureErrorWidget(
              failure: failure,
            );
          },
          orElse: () {
            return SizedBox();
          },
        );
      },
    );
  }
}
