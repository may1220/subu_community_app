import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/exception.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/features/transactions/data/datasources/transactions_datasource.dart';
import 'package:vshop/features/transactions/data/mapper/transactions_mapper.dart';
import 'package:vshop/features/transactions/data/models/transaction_request_model.dart';
import 'package:vshop/features/transactions/data/models/transactions_list_model.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/features/transactions/domain/entities/transactions_list.dart';
import 'package:vshop/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:vshop/injection/injection_container.dart';

import '../../../auth/domain/entities/auth_response.dart';

@LazySingleton(as: TransactionsRepository)
class TransactionsRepositoryImpl implements TransactionsRepository {
  final TransactionsDatasource datasource;
  var box = Hive.box<AuthResponse>("login_user");

  TransactionsRepositoryImpl(this.datasource);

  @override
  Future<Either<Failure, TransactionsList>> getTransactions(
      TransactionListRequestModel currentYear) async {
    try {
      bool connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        String committeeId = box.get('auth_user')?.userId ?? '';

        //prepare to request
        TransactionsListModel response =
            await datasource.getTransaction(committeeId, currentYear);
        TransactionsMapper mapper = TransactionsMapper();
        TransactionsList transactions = mapper.mapToDomain(response);
        return Right(transactions);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }
}
