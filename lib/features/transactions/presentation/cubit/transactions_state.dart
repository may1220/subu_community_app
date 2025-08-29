part of 'transactions_cubit.dart';

@freezed
class TransactionsState with _$TransactionsState {
  const factory TransactionsState.initial() = _Initial;
  const factory TransactionsState.loading() = _Loading;
  const factory TransactionsState.success(
      {required TransactionsList transactionsObject,
      required List<Transactions> transactionsList,
      required bool hasReachMax,
      required int currentPage}) = _Success;
  const factory TransactionsState.error({required Failure failure}) = _Error;
}
