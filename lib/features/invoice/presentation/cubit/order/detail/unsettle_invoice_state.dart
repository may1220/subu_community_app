part of 'unsettle_invoice_cubit.dart';

enum Status {
  initial,
  loading,
  success,
  searchSuccess,
  error,
}

@freezed
class UnsettleInvoiceState with _$UnsettleInvoiceState {
  const factory UnsettleInvoiceState({
    @Default(Status.initial) Status status,
    @Default([]) List<Invoice> invoiceList,
    // @Default([]) List<Invoice> searchedInvoiceList,
    // @Default(false) bool hasReachMax,
    // @Default(0) int currentPage,
    @Default(UnknownFailure('', '')) Failure failure,
  }) = _Initial;
}
