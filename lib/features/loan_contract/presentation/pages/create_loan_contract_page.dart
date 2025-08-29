import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_precreate_response.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/create_loan_contract/create_loan_contract_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/pages/create_loan_contract_body.dart';

class CreateLoanContractPage extends StatelessWidget {
  final LoanContractPrecreateData data;
  const CreateLoanContractPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CreateLoanContractCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(APP_PAGE.createLoanContract.toTitle),
        ),
        body: CreateLoanContractBody(data: data),
      ),
    );
  }
}
