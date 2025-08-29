import 'package:injectable/injectable.dart';
import 'package:vshop/core/network/api_service.dart';
import 'package:vshop/features/deposit_contract/deposit_contract.dart';

abstract class DepositContractDatasource {
  Future<DepositContractListResponseModel> getDepositContractList(
      String committeeId, ContractRequestModel depositRequest);
}

@LazySingleton(as: DepositContractDatasource)
class DepositContractDatasourceImpl implements DepositContractDatasource {
  final ApiService apiService;

  DepositContractDatasourceImpl(this.apiService);

  @override
  Future<DepositContractListResponseModel> getDepositContractList(
      String committeeId, ContractRequestModel depositRequest) {
    return apiService.getDepositList(
        committeeId: committeeId,
        pageNo: depositRequest.pageNo,
        pageSize: depositRequest.pageSize);
  }
}
