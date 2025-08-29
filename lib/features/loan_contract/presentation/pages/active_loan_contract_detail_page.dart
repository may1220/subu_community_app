import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_detail/cubit/paid_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_detail/cubit/to_collect_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_detail/cubit/to_transfer_cubit.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/vshop_appbar.dart';
import 'package:vshop/features/loan_contract/presentation/pages/active_loan_contract_detail_body.dart';

class ActiveLoanContractDetail extends StatefulWidget {
  final String loanId;

  const ActiveLoanContractDetail({Key? key, required this.loanId})
      : super(key: key);

  @override
  State<ActiveLoanContractDetail> createState() =>
      _ActiveLoanContractDetailState();
}

class _ActiveLoanContractDetailState extends State<ActiveLoanContractDetail> {
  @override
  void initState() {
    context.read<ToTransferCubit>().toTransferLoanDetail(widget.loanId);
    context.read<ToCollectCubit>().toCollectLoanDetail(widget.loanId);
    context.read<PaidCubit>().paidLoanDetail(widget.loanId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: VShopAppBar(
        title: Text(APP_PAGE.loanContract.toTitle, style: context.headline6),
        type: AppbarType.dialog,
      ),
      body: ActiveLoanContractDetailBody(
        loanId: widget.loanId,
      ),
    );
  }
}
