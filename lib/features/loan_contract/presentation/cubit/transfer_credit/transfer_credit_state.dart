part of 'transfer_credit_cubit.dart';

@freezed
class TransferCreditState with _$TransferCreditState {
  const factory TransferCreditState.initial() = _Initial;
  const factory TransferCreditState.loading() = _Loading;
  const factory TransferCreditState.success(
      {required TransferCreditPointResponse response}) = _Success;
  const factory TransferCreditState.error({required Failure failure}) = _Error;
}
