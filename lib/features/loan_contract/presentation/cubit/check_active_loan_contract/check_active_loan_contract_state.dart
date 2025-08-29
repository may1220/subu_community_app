part of 'check_active_loan_contract_cubit.dart';

@freezed
class CheckActiveLoanContractState with _$CheckActiveLoanContractState {
  const factory CheckActiveLoanContractState.initial() = _Initial;
  const factory CheckActiveLoanContractState.loading() = _Loading;
  const factory CheckActiveLoanContractState.success(
          {required LoanContractPrecreateResponse loanContractPrecreate}) =
      _Success;
  const factory CheckActiveLoanContractState.error({required Failure failure}) =
      _Error;
}
