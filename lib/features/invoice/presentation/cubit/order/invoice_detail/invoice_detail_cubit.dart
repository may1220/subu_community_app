import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../../../../../core/error/failure.dart';
import '../../../../domain/entities/invoice_detail.dart';
import '../../../../domain/usecases/invoice_usecase.dart';
import '../detail/order_detail_cubit.dart';

part 'invoice_detail_state.dart';
part 'invoice_detail_cubit.freezed.dart';

@injectable
class InvoiceDetailCubit extends Cubit<InvoiceDetailState> {
  final GetInvoiceDetail getInvoiceDetailUsecase;
  InvoiceDetailCubit(this.getInvoiceDetailUsecase)
      : super(const InvoiceDetailState(status: Status.initial));

  Future<void> getInvoiceDetail({required String invoiceId}) async {
    emit(const InvoiceDetailState(status: Status.loading));
    var result = await getInvoiceDetailUsecase.call(invoiceId: invoiceId);
    result.fold(
        (l) => emit(state.copyWith(status: Status.error, failure: l)),
        (r) => emit(state.copyWith(
              status: Status.success,
              invoiceDetail: r,
            )));
  }
}
