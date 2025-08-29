import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/core/usecase/usecase.dart';
import 'package:vshop/features/deposit_contract/deposit_contract.dart';
import 'package:vshop/features/loan_contract/data/models/request/collect_cash_request_model.dart';
import 'package:vshop/features/loan_contract/data/models/request/create/create_contract_request_model.dart';
import 'package:vshop/features/loan_contract/data/models/request/loan_contract_detail_request_model.dart';
import 'package:vshop/features/loan_contract/data/models/request/transfer_request_model.dart';
import 'package:vshop/features/loan_contract/domain/entities/collect_cash_detail_response.dart';
import 'package:vshop/features/loan_contract/domain/entities/collect_cash_response.dart';
import 'package:vshop/features/loan_contract/domain/entities/create_loan_contract_response.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_detail.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_precreate_response.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_list.dart';
import 'package:vshop/features/loan_contract/domain/entities/transfer_credit_point_response.dart';
import 'package:vshop/features/loan_contract/domain/repositories/loan_contract_repository.dart';

@LazySingleton()
class GetLoanContractList
    implements ParamUsecase<LoanContractListResponse, ContractRequestModel> {
  final LoanContractRepository repository;

  GetLoanContractList(this.repository);
  @override
  Future<Either<Failure, LoanContractListResponse>> call(
      ContractRequestModel param) {
    return repository.getLoanList(param);
  }
}

@LazySingleton()
class CheckActiveLoanContract
    implements Usecase<LoanContractPrecreateResponse> {
  final LoanContractRepository repository;

  CheckActiveLoanContract(this.repository);

  @override
  Future<Either<Failure, LoanContractPrecreateResponse>> call() {
    return repository.checkActiveLoanContract();
  }
}

@LazySingleton()
class CreateLoanContract
    implements
        ParamUsecase<CreateLoanContractResponse, CreateContractRequestModel> {
  final LoanContractRepository repository;

  CreateLoanContract(this.repository);

  @override
  Future<Either<Failure, CreateLoanContractResponse>> call(
      CreateContractRequestModel param) {
    return repository.createLoanContract(param);
  }
}

@LazySingleton()
class GetLoanContractDetail
    implements
        ParamUsecase<LoanContractDetailResponse,
            LoanContractDetailRequestModel> {
  final LoanContractRepository repository;

  GetLoanContractDetail(this.repository);

  @override
  Future<Either<Failure, LoanContractDetailResponse>> call(
      LoanContractDetailRequestModel param) {
    return repository.getLoanContractDetail(param);
  }
}

@LazySingleton()
class TransferToOneMember
    implements
        ParamUsecase<TransferCreditPointResponse, TransferCreditRequestModel> {
  final LoanContractRepository repository;

  TransferToOneMember(this.repository);

  @override
  Future<Either<Failure, TransferCreditPointResponse>> call(
      TransferCreditRequestModel param) {
    return repository.transferCreditPointToOneMember(param);
  }
}

@LazySingleton()
class TransferToAllMember
    implements
        ParamUsecase<TransferCreditPointResponse, TransferCreditRequestModel> {
  final LoanContractRepository repository;

  TransferToAllMember(this.repository);

  @override
  Future<Either<Failure, TransferCreditPointResponse>> call(
      TransferCreditRequestModel param) {
    return repository.transferCreditPointToAllMember(param);
  }
}

@LazySingleton()
class CollectCashFromMember {
  final LoanContractRepository repository;

  CollectCashFromMember(this.repository);
  Future<Either<Failure, CollectCashResponse>> call(
      CollectCashParam param, CollectCashRequestModel request) {
    return repository.collectCashFromMember(param, request);
  }
}

@LazySingleton()
class GetCollectCashDetail
    implements ParamUsecase<CollectCashDetailResponse, CollectCashParam> {
  final LoanContractRepository repository;

  GetCollectCashDetail(this.repository);

  @override
  Future<Either<Failure, CollectCashDetailResponse>> call(
      CollectCashParam param) {
    return repository.collectCashDetail(param);
  }
}
