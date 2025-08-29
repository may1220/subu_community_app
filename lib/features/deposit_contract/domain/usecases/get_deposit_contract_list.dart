import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/core/usecase/usecase.dart';
import 'package:vshop/features/deposit_contract/data/models/request_model/contract_request_model.dart';
import 'package:vshop/features/deposit_contract/domain/entities/deposit_contract_response.dart';
import 'package:vshop/features/deposit_contract/domain/repositories/repositories.dart';

@LazySingleton()
class GetDepositContractList
    implements ParamUsecase<DepositContractListResponse, ContractRequestModel> {
  final DepositContractRepository repository;

  GetDepositContractList(this.repository);

  @override
  Future<Either<Failure, DepositContractListResponse>> call(
      ContractRequestModel param) {
    return repository.getDepositList(param);
  }
}
