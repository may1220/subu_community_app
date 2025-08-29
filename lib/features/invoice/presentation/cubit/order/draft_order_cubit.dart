import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/error/failure.dart';
import '../../../domain/entities/list_request_model.dart';
import '../../../domain/entities/order_list.dart';
import '../../../domain/usecases/order_usecase.dart';

part 'draft_order_state.dart';
part 'draft_order_cubit.freezed.dart';

@injectable
class DraftOrderCubit extends Cubit<DraftOrderState> {
  final GetOrders getOrderListUsecase;
  DraftOrderCubit(this.getOrderListUsecase)
      : super(const DraftOrderState(status: Status.initial));

  int pageSize = 10;

  Future<void> getOrderList() async {
    emit(const DraftOrderState(status: Status.loading));
    var result = await getOrderListUsecase.call(
        'draft',
        ListRequestModel(
          pageNo: 1,
          pageSize: pageSize,
        ));
    result.fold(
        (l) => emit(DraftOrderState(status: Status.error, failure: l)),
        (r) => emit(DraftOrderState(
            status: Status.success,
            orderList: r.orderList,
            currentPage: r.metadata!.currentPage!,
            hasReachMax: r.metadata!.currentPage == r.metadata!.totalPages)));
  }

  Future<void> loadMore({required bool isSettled}) async {
    if (state.hasReachMax) return;
    ListRequestModel listRequestModel =
        ListRequestModel(pageNo: (state.currentPage) + 1, pageSize: 10);
    var result = await getOrderListUsecase.call('draft', listRequestModel);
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
        'draft', ListRequestModel(searchTerm: value));
    result.fold(
        (l) => emit(state.copyWith(status: Status.error, failure: l)),
        (r) => emit(state.copyWith(
              status: Status.searchSuccess,
              searchedOrderList: r.orderList,
            )));
  }
}
