import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/fullscreen_page.dart';
import 'package:vshop/core/widget/loading_dialog.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/check_active_loan_contract/check_active_loan_contract_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_list/loan_contract_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/pages/loan_contract_list_body.dart';

class LoanContractPage extends StatelessWidget {
  const LoanContractPage({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<LoanContractCubit>().getLoanList();

    RefreshController _refreshController =
        RefreshController(initialRefresh: false);

    void _onRefresh() async {
      context.read<LoanContractCubit>().getLoanList();

      // monitor network fetch
      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use refreshFailed()

      _refreshController.refreshCompleted();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(APP_PAGE.loanContract.toTitle),
      ),
      floatingActionButton: BlocListener<CheckActiveLoanContractCubit,
          CheckActiveLoanContractState>(
        listener: (context, state) {
          state.when(
              initial: () {},
              loading: () {
                showLoadingDialog(context, "Checking", 'Please Wait');
              },
              success: (data) {
                context.pop();
                context.push(APP_PAGE.preCreatedLoanContracted.toPath,
                    extra: data);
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
        child: FloatingActionButton(
          tooltip: 'Create Loan',
          backgroundColor: Theme.of(context).colorScheme.primary,
          shape: const CircleBorder(),
          onPressed: () {
            context.read<CheckActiveLoanContractCubit>().checkActiveContract();
          },
          child: Icon(
            Icons.add,
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
      ),
      body: const LoanContractListBodyWidget(),
    );
  }
}
