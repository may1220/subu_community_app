import 'package:injectable/injectable.dart';
import 'package:vshop/core/network/api_service.dart';
import 'package:vshop/features/transactions/data/models/transaction_request_model.dart';
import 'package:vshop/features/transactions/data/models/transactions_list_model.dart';

abstract class TransactionsDatasource {
  Future<TransactionsListModel> getTransaction(
      String shopId, TransactionListRequestModel requestModel);
}

@LazySingleton(as: TransactionsDatasource)
class TransactionsDatasourceImpl implements TransactionsDatasource {
  final ApiService apiService;

  TransactionsDatasourceImpl(this.apiService);
  @override
  Future<TransactionsListModel> getTransaction(
      String shopId, TransactionListRequestModel requestModel) {
    return apiService.getTransactions(
        shopId: shopId,
        currentYear: requestModel.year,
        pageNo: requestModel.pageNo,
        pageSize: requestModel.pageSize);
  }
}
