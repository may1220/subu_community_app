import 'package:dartz/dartz.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/deposit_contract/data/models/models.dart';
import 'package:vshop/features/deposit_contract/data/models/request_model/contract_request_model.dart';

import '../entities/fundreceived_contract_response.dart';

abstract class FundReceivedRepository {
  Future<Either<Failure, FundReceivedContractListResponse>> getFundReceivedList(
      ContractRequestModel request);
}
