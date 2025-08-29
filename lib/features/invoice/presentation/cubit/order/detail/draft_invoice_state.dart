part of 'draft_invoice_cubit.dart';

@freezed
class DraftInvoiceState with _$DraftInvoiceState {
  const factory DraftInvoiceState({
    @Default(Status.initial) Status status,
    @Default([]) List<Invoice> invoiceList,
    String? totalAmount,
    String? pointPayAmount,
    String? cashDownAmount,
    // @Default([]) List<Invoice> searchedInvoiceList,
    // @Default(false) bool hasReachMax,
    // @Default(0) int currentPage,
    @Default(UnknownFailure('', '')) Failure failure,
  }) = _Initial;
}
