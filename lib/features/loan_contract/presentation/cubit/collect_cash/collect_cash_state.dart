part of 'collect_cash_cubit.dart';

@freezed
class CollectCashState with _$CollectCashState {
  const factory CollectCashState.initial() = _Initial;
  const factory CollectCashState.loading() = _Loading;
  const factory CollectCashState.success(
      {required CollectCashResponse response}) = _Success;
  const factory CollectCashState.error({required Failure failure}) = _Error;
}
