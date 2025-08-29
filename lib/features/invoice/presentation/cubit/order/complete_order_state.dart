part of 'complete_order_cubit.dart';

@freezed
class CompleteOrderState with _$CompleteOrderState {
  const factory CompleteOrderState({
    @Default(Status.initial) Status status,
    @Default([]) List<OrderEntity> orderList,
    @Default([]) List<OrderEntity> searchedOrderList,
    @Default(false) bool hasReachMax,
    @Default(0) int currentPage,
    @Default(UnknownFailure('', '')) Failure failure,
  }) = _Initial;
}
