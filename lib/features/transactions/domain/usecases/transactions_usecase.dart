import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/features/transactions/data/models/transaction_request_model.dart';
import 'package:vshop/features/transactions/domain/entities/transactions_list.dart';
import 'package:vshop/features/transactions/domain/repositories/transactions_repository.dart';

@LazySingleton()
class GetTransactionsList {
  final TransactionsRepository repository;

  GetTransactionsList(this.repository);
  @override
  Future<Either<Failure, TransactionsList>> call(
      {required TransactionListRequestModel listRequestModel}) {
    return repository.getTransactions(listRequestModel);
  }
}
