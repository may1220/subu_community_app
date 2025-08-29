part of 'to_transfer_cubit.dart';

@freezed
class ToTransferState with _$ToTransferState {
  const factory ToTransferState.initial() = _Initial;
  const factory ToTransferState.loading() = _Loading;
  const factory ToTransferState.success(
          LoanContractDetailResponse r, List<ContractDetail>? contractDetail) =
      _Success;
  const factory ToTransferState.searchSuccess(
          LoanContractDetailResponse r, List<ContractDetail>? contractDetail) =
      _SearchSuccess;

  const factory ToTransferState.error(Failure failure) = _Error;
}
