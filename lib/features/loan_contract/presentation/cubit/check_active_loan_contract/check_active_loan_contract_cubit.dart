import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/deposit_contract/deposit_contract.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_precreate_response.dart';
import 'package:vshop/features/loan_contract/domain/usecases/loan_contract_usecase.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_detail/cubit/paid_cubit.dart';

part 'check_active_loan_contract_state.dart';
part 'check_active_loan_contract_cubit.freezed.dart';

@injectable
class CheckActiveLoanContractCubit extends Cubit<CheckActiveLoanContractState> {
  final CheckActiveLoanContract checkActiveLoanContract;
  CheckActiveLoanContractCubit(this.checkActiveLoanContract)
      : super(const CheckActiveLoanContractState.initial());
  Future<void> checkActiveContract() async {
    emit(const CheckActiveLoanContractState.initial());
    emit(const CheckActiveLoanContractState.loading());

    var result = await checkActiveLoanContract.call();
    result.fold((l) => emit(CheckActiveLoanContractState.error(failure: l)),
        (r) {
      var i = r.payload.data.members;
      emit(CheckActiveLoanContractState.success(loanContractPrecreate: r));
    });
  }
}
