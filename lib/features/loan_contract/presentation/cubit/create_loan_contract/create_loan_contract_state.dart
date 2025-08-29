part of 'create_loan_contract_cubit.dart';

@freezed
class CreateLoanContractState with _$CreateLoanContractState {
  const factory CreateLoanContractState.initial() = _Initial;

  const factory CreateLoanContractState.loading() = _Loading;
  const factory CreateLoanContractState.success(
      {required CreateLoanContractResponse response}) = _Success;
  const factory CreateLoanContractState.error({required Failure failure}) =
      _Error;
}
