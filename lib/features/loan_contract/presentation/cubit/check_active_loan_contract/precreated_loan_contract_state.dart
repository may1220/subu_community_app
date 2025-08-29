part of 'precreated_loan_contract_cubit.dart';

// @freezed
// class PrecreatedLoanContractState with _$PrecreatedLoanContractState {
//   const factory PrecreatedLoanContractState.initial() = _Initial;
// }

@freezed
class PrecreatedLoanContractState with _$PrecreatedLoanContractState {
  const factory PrecreatedLoanContractState.initial() = _Initial;
  const factory PrecreatedLoanContractState.loading() = _Loading;
  const factory PrecreatedLoanContractState.success(
      List<LoanContractPrecreateMemberData>? memberList,
      List<LoanContractPrecreateMemberData>? list) = _Success;
  const factory PrecreatedLoanContractState.searchSuccess(
          List<LoanContractPrecreateMemberData>? memberList,
          List<LoanContractPrecreateMemberData>? searchedMemberList) =
      _SearchSuccess;

  const factory PrecreatedLoanContractState.error(Failure failure) = _Error;
}
