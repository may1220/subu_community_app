import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/core/usecase/usecase.dart';
import 'package:vshop/features/deposit_contract/data/models/request_model/contract_request_model.dart';

import '../entities/fundreceived_contract_response.dart';
import '../repositories/fund_received_repository.dart';

@LazySingleton()
class GetFundReceivedUsecase
    implements
        ParamUsecase<FundReceivedContractListResponse, ContractRequestModel> {
  final FundReceivedRepository repository;

  GetFundReceivedUsecase(this.repository);

  @override
  Future<Either<Failure, FundReceivedContractListResponse>> call(
      ContractRequestModel param) {
    return repository.getFundReceivedList(param);
  }
}
