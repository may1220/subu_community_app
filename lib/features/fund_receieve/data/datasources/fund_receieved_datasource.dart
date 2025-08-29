import 'package:injectable/injectable.dart';
import 'package:vshop/core/network/api_service.dart';
import 'package:vshop/features/deposit_contract/deposit_contract.dart';
import 'package:vshop/features/fund_receieve/data/models/models.dart';

abstract class FundReceivedDatasource {
  Future<FundReceivedContractListResponseModel> getFundReceivedList(
      String committeeId, ContractRequestModel depositRequest);
}

@LazySingleton(as: FundReceivedDatasource)
class FundReceivedDatasourceImpl implements FundReceivedDatasource {
  final ApiService apiService;

  FundReceivedDatasourceImpl(this.apiService);

  @override
  Future<FundReceivedContractListResponseModel> getFundReceivedList(
      String committeeId, ContractRequestModel depositRequest) {
    return apiService.getFundReceivedList(
        committeeId: committeeId,
        status: 'transfered',
        pageNo: depositRequest.pageNo,
        pageSize: depositRequest.pageSize);
  }
}
