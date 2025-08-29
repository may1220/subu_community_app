import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/transactions/data/models/transaction_request_model.dart';
import 'package:vshop/features/transactions/domain/entities/transactions_list.dart';
import 'package:vshop/features/transactions/domain/usecases/transactions_usecase.dart';

part 'transactions_state.dart';
part 'transactions_cubit.freezed.dart';

@injectable
class TransactionsCubit extends Cubit<TransactionsState> {
  final GetTransactionsList transactionsUsecase;
  TransactionsCubit(this.transactionsUsecase)
      : super(const TransactionsState.initial());
  Future<void> getTransactions(int currentYear) async {
    emit(const TransactionsState.loading());
    var result = await transactionsUsecase.call(
        listRequestModel: TransactionListRequestModel(
            year: currentYear, pageNo: 1, pageSize: 10));
    result.fold(
        (failure) => emit(TransactionsState.error(failure: failure)),
        (transactionObj) => emit(TransactionsState.success(
            transactionsList: transactionObj.transactionsList!,
            transactionsObject: transactionObj,
            currentPage: transactionObj.metadata.currentPage!,
            hasReachMax: transactionObj.metadata.totalPages ==
                transactionObj.metadata.currentPage!)));
  }

  Future<void> loadMore() async {
    TransactionsList? transactionObj;
    List<Transactions> list = [];
    int current = 1;
    bool hasReach = false;
    state.maybeWhen(
        // success: (data, hasReachMax, currentPage) {
        //   print('success');
        //   list = data;
        //   current = currentPage;
        //   hasReach = hasReachMax;
        // },
        success:
            (transactionsObject, transactionsList, hasReachMax, currentPage) {
          transactionObj = transactionsObject;
          list = transactionsList;
          current = currentPage;
          hasReach = hasReachMax;
        },
        orElse: () {});
    if (!hasReach) {
      current = current + 1;
      var result = await transactionsUsecase.call(
          listRequestModel: TransactionListRequestModel(
              year: int.parse(transactionObj!.currentYear),
              pageNo: current,
              pageSize: 10));
      result.fold(
          (failure) => emit(TransactionsState.error(failure: failure)),
          (transactionObj) => {
                emit(TransactionsState.success(
                  transactionsObject: transactionObj,
                  transactionsList: List.of(list)
                    ..addAll(transactionObj.transactionsList!),
                  currentPage: transactionObj.metadata.currentPage!,
                  hasReachMax: transactionObj.metadata.totalPages ==
                      transactionObj.metadata.currentPage,
                ))
              });
    }
  }
}
