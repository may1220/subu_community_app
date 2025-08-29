import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failure.dart';
import '../../../domain/entities/list_request_model.dart';
import '../../../domain/entities/order_list.dart';
import '../../../domain/usecases/order_usecase.dart';
import 'draft_order_cubit.dart';

part 'complete_order_state.dart';
part 'complete_order_cubit.freezed.dart';

@injectable
class CompleteOrderCubit extends Cubit<CompleteOrderState> {
  final GetOrders getOrderListUsecase;
  CompleteOrderCubit(this.getOrderListUsecase)
      : super(const CompleteOrderState(status: Status.initial));

  int pageSize = 10;
  Future<void> getOrderList() async {
    emit(const CompleteOrderState(status: Status.loading));
    var result = await getOrderListUsecase.call(
        'notDraft',
        ListRequestModel(
          pageNo: 1,
          pageSize: pageSize,
        ));
    result.fold(
        (l) => emit(CompleteOrderState(status: Status.error, failure: l)),
        (r) => emit(CompleteOrderState(
            status: Status.success,
            orderList: r.orderList,
            currentPage: r.metadata!.currentPage!,
            hasReachMax: r.metadata!.currentPage == r.metadata!.totalPages)));
  }

  Future<void> loadMore({required bool isSettled}) async {
    if (state.hasReachMax) return;
    ListRequestModel listRequestModel =
        ListRequestModel(pageNo: (state.currentPage) + 1, pageSize: 10);
    var result = await getOrderListUsecase.call('notDraft', listRequestModel);
    result.fold(
        (failure) =>
            emit(state.copyWith(status: Status.error, failure: failure)),
        (r) => emit(state.copyWith(
              status: Status.success,
              orderList: List.of(state.orderList)..addAll(r.orderList),
              currentPage: r.metadata!.currentPage!,
              hasReachMax: r.metadata!.totalPages == r.metadata!.currentPage,
            )));
  }

  void clearSearch() {
    emit(state.copyWith(status: Status.loading));
    emit(state.copyWith(
        status: Status.success,
        orderList: state.orderList,
        searchedOrderList: state.searchedOrderList,
        currentPage: state.currentPage,
        hasReachMax: state.hasReachMax));
  }

  Future<void> searchInvoice({required String value}) async {
    emit(state.copyWith(status: Status.loading));
    var result = await getOrderListUsecase.call(
        'notDraft', ListRequestModel(searchTerm: value));
    result.fold(
        (l) => emit(state.copyWith(status: Status.error, failure: l)),
        (r) => emit(state.copyWith(
              status: Status.searchSuccess,
              searchedOrderList: r.orderList,
            )));
  }
}
