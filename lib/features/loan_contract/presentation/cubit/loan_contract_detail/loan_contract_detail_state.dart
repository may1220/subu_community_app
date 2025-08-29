part of 'loan_contract_detail_cubit.dart';

@freezed
class LoanContractDetailState with _$LoanContractDetailState {
  const factory LoanContractDetailState.initial() = _Initial;
  const factory LoanContractDetailState.loading() = _Loading;
  const factory LoanContractDetailState.success(
          LoanContractDetailResponse r, List<ContractDetail>? contractDetail) =
      _Success;
  const factory LoanContractDetailState.searchSuccess(
          LoanContractDetailResponse r, List<ContractDetail>? contractDetail) =
      _SearchSuccess;

  const factory LoanContractDetailState.error(Failure failure) = _Error;
}
