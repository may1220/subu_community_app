part of 'paid_cubit.dart';

@freezed
class PaidState with _$PaidState {
  const factory PaidState.initial() = _Initial;
  const factory PaidState.loading() = _Loading;
  const factory PaidState.success(
          LoanContractDetailResponse r, List<ContractDetail>? contractDetail) =
      _Success;
  const factory PaidState.searchSuccess(
          LoanContractDetailResponse r, List<ContractDetail>? contractDetail) =
      _SearchSuccess;

  const factory PaidState.error(Failure failure) = _Error;
}
