part of 'draft_order_cubit.dart';

enum Status {
  initial,
  loading,
  success,
  searchSuccess,
  error,
}

@freezed
class DraftOrderState with _$DraftOrderState {
  const factory DraftOrderState({
    @Default(Status.initial) Status status,
    @Default([]) List<OrderEntity> orderList,
    @Default([]) List<OrderEntity> searchedOrderList,
    @Default(false) bool hasReachMax,
    @Default(0) int currentPage,
    @Default(UnknownFailure('', '')) Failure failure,
  }) = _Initial;
}
