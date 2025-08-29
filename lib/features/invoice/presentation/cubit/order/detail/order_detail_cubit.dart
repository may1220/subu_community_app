import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../../../../../core/error/failure.dart';
import '../../../../domain/entities/invoice_list.dart';
import '../../../../domain/entities/list_request_model.dart';
import '../../../../domain/usecases/order_usecase.dart';

part 'order_detail_state.dart';
part 'order_detail_cubit.freezed.dart';

@injectable
class OrderDetailCubit extends Cubit<OrderDetailState> {
  final GetOrderDetail getOrderDetailUsecase;
  OrderDetailCubit(this.getOrderDetailUsecase)
      : super(const OrderDetailState(status: Status.initial));

  Future<void> getDraftOrderDetail({required String settlementId}) async {
    emit(state.copyWith(status: Status.loading));
    var result = await getOrderDetailUsecase.call(
        stauts: 'draft',
        settlementId: settlementId,
        listRequestModel: ListRequestModel());
    result.fold(
        (l) => emit(state.copyWith(status: Status.error)),
        (r) => emit(state.copyWith(
            status: Status.success,
            invoiceList: r.invoiceList!,
            totalAmount: r.totalAmount,
            cashDownAmount: r.cashDownAmount,
            pointPayAmount: r.pointPayAmount)));
  }

  Future<void> getUnsettleOrderDetail({required String settlementId}) async {
    emit(state.copyWith(status: Status.loading));
    var result = await getOrderDetailUsecase.call(
        stauts: 'notDraft',
        settlementId: settlementId,
        listRequestModel: ListRequestModel());
    result.fold(
        (l) => emit(state.copyWith(status: Status.error)),
        (r) => emit(state.copyWith(
            status: Status.success,
            invoiceList: r.invoiceList!,
            totalAmount: r.totalAmount,
            cashDownAmount: r.cashDownAmount,
            pointPayAmount: r.pointPayAmount)));
  }

  Future<void> searchDraft(String value, {required String settlementId}) async {
    emit(state.copyWith(status: Status.loading));
    var result = await getOrderDetailUsecase.call(
        stauts: 'draft',
        settlementId: settlementId,
        listRequestModel: ListRequestModel(searchTerm: value));
    result.fold(
        (l) => emit(state.copyWith(status: Status.error)),
        (r) => emit(state.copyWith(
            status: Status.success,
            invoiceList: r.invoiceList!,
            totalAmount: r.totalAmount,
            cashDownAmount: r.cashDownAmount,
            pointPayAmount: r.pointPayAmount)));
  }

  Future<void> searchUnsettle(String value,
      {required String settlementId}) async {
    emit(state.copyWith(status: Status.loading));
    var result = await getOrderDetailUsecase.call(
        stauts: 'notDraft',
        settlementId: settlementId,
        listRequestModel: ListRequestModel(searchTerm: value));
    result.fold(
        (l) => emit(state.copyWith(status: Status.error)),
        (r) => emit(state.copyWith(
            status: Status.success,
            invoiceList: r.invoiceList!,
            totalAmount: r.totalAmount,
            cashDownAmount: r.cashDownAmount,
            pointPayAmount: r.pointPayAmount)));
  }
}
