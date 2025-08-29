import 'package:dartz/dartz.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/deposit_contract/data/models/models.dart';
import 'package:vshop/features/deposit_contract/data/models/request_model/contract_request_model.dart';
import 'package:vshop/features/deposit_contract/domain/entities/entities.dart';

abstract class DepositContractRepository {
  Future<Either<Failure, DepositContractListResponse>> getDepositList(
      ContractRequestModel request);
}
