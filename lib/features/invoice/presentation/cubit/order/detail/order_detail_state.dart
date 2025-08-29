part of 'order_detail_cubit.dart';

enum Status {
  initial,
  loading,
  success,
  // searchSuccess,
  error,
}

@freezed
class OrderDetailState with _$OrderDetailState {
  const factory OrderDetailState({
    @Default(Status.initial) Status status,
    @Default([]) List<Invoice> invoiceList,
    int? totalAmount,
    int? pointPayAmount,
    int? cashDownAmount,
    // @Default([]) List<Invoice> searchedInvoiceList,
    // @Default(false) bool hasReachMax,
    // @Default(0) int currentPage,
    @Default(UnknownFailure('', '')) Failure failure,
  }) = _Initial;
}
