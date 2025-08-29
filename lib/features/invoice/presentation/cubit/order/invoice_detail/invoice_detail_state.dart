part of 'invoice_detail_cubit.dart';

@freezed
class InvoiceDetailState with _$InvoiceDetailState {
  const factory InvoiceDetailState({
    @Default(Status.initial) Status status,
    @Default(null) InvoiceDetail? invoiceDetail,
    @Default(UnknownFailure('', '')) Failure failure,
  }) = _Initial;
}
