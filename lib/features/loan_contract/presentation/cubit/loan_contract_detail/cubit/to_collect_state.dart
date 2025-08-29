part of 'to_collect_cubit.dart';

@freezed
class ToCollectState with _$ToCollectState {
  const factory ToCollectState.initial() = _Initial;
  const factory ToCollectState.loading() = _Loading;
  const factory ToCollectState.success(
          LoanContractDetailResponse r, List<ContractDetail>? contractDetail) =
      _Success;
  const factory ToCollectState.searchSuccess(
          LoanContractDetailResponse r, List<ContractDetail>? contractDetail) =
      _SearchSuccess;

  const factory ToCollectState.error(Failure failure) = _Error;
}
