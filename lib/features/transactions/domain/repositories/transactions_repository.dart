import 'package:dartz/dartz.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/transactions/data/models/transaction_request_model.dart';
import 'package:vshop/features/transactions/domain/entities/transactions_list.dart';

abstract class TransactionsRepository {
  Future<Either<Failure, TransactionsList>> getTransactions(
      TransactionListRequestModel requestModel);
}
