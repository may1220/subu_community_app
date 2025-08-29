part of 'collect_cash_detail_cubit.dart';

@freezed
class CollectCashDetailState with _$CollectCashDetailState {
  const factory CollectCashDetailState.initial() = _Initial;
  const factory CollectCashDetailState.loading() = _Loading;
  const factory CollectCashDetailState.success(
      {required CollectCashDetailResponse response}) = _Success;
  const factory CollectCashDetailState.error({required Failure failure}) =
      _Errror;
}
