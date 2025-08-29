import 'package:dartz/dartz.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/deposit_contract/data/models/request_model/contract_request_model.dart';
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

abstract class LoanContractRepository {
  Future<Either<Failure, LoanContractListResponse>> getLoanList(
      ContractRequestModel request);
  Future<Either<Failure, LoanContractPrecreateResponse>>
      checkActiveLoanContract();

  Future<Either<Failure, CreateLoanContractResponse>> createLoanContract(
      CreateContractRequestModel param);
  Future<Either<Failure, LoanContractDetailResponse>> getLoanContractDetail(
      LoanContractDetailRequestModel param);

  Future<Either<Failure, TransferCreditPointResponse>>
      transferCreditPointToOneMember(TransferCreditRequestModel param);
  Future<Either<Failure, TransferCreditPointResponse>>
      transferCreditPointToAllMember(TransferCreditRequestModel param);
  Future<Either<Failure, CollectCashResponse>> collectCashFromMember(
      CollectCashParam param, CollectCashRequestModel request);
  Future<Either<Failure, CollectCashDetailResponse>> collectCashDetail(
      CollectCashParam param);
}
