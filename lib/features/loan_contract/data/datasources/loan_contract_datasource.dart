import 'package:injectable/injectable.dart';
import 'package:vshop/core/network/api_service.dart';
import 'package:vshop/features/deposit_contract/data/models/request_model/contract_request_model.dart';
import 'package:vshop/features/loan_contract/data/models/collect_cash_detail_response_model.dart';
import 'package:vshop/features/loan_contract/data/models/collect_cash_response_model.dart';
import 'package:vshop/features/loan_contract/data/models/create_loan_contract_model.dart';
import 'package:vshop/features/loan_contract/data/models/loan_contract_detail_model.dart';
import 'package:vshop/features/loan_contract/data/models/loan_contract_list_model.dart';
import 'package:vshop/features/loan_contract/data/models/loan_contract_precreate_response_model.dart';
import 'package:vshop/features/loan_contract/data/models/request/collect_cash_request_model.dart';
import 'package:vshop/features/loan_contract/data/models/request/create/create_contract_request_model.dart';
import 'package:vshop/features/loan_contract/data/models/request/loan_contract_detail_request_model.dart';
import 'package:vshop/features/loan_contract/data/models/request/transfer_request_model.dart';
import 'package:vshop/features/loan_contract/data/models/transfer_credit_point_response_model.dart';

abstract class LoanContractDatasource {
  Future<LoanContractListResponseModel> getLoanlist(
      String committeeId, ContractRequestModel requestModel);
  Future<LoanContractPrecreateResponseModel> checkActiveLoanContract(
      String committeeId);
  Future<CreateLoanContractResponseModel> createLoanContract(
      String committeeId, CreateContractRequestModel param);
  Future<LoanContractDetailResponseModel> getLoanContractDetail(
      String committeeId, LoanContractDetailRequestModel param);

  Future<TransferCreditPointResponseModel> transferCreditPointToOneMember(
      String committeeId, TransferCreditRequestModel param);
  Future<TransferCreditPointResponseModel> transferCreditPointToAllMember(
      String committeeId, TransferCreditRequestModel param);
  Future<CollectCashResponseModel> collectCashFromMember(String committeeId,
      CollectCashParam param, CollectCashRequestModel request);
  Future<CollectCashDetailResponseModel> collectCashDetail(
      String committeeId, CollectCashParam param);
  Future<dynamic> requestToken();
}

@LazySingleton(as: LoanContractDatasource)
class LoanContractDatasourceImpl implements LoanContractDatasource {
  final ApiService apiService;

  LoanContractDatasourceImpl(this.apiService);

  @override
  Future<LoanContractListResponseModel> getLoanlist(
      String committeeId, ContractRequestModel requestModel) {
    return apiService.getLoanList(
        committeeId: committeeId,
        pageNo: requestModel.pageNo,
        pageSize: requestModel.pageSize);
  }

  @override
  Future<LoanContractPrecreateResponseModel> checkActiveLoanContract(
      String committeeId) {
    return apiService.checkActiveLoanContract(committeeId: committeeId);
  }

  @override
  Future<CreateLoanContractResponseModel> createLoanContract(
      String committeeId, CreateContractRequestModel param) {
    return apiService.createLoanContract(
        committeeId: committeeId, request: param);
  }

  @override
  Future<LoanContractDetailResponseModel> getLoanContractDetail(
      String committeeId, LoanContractDetailRequestModel param) {
    return apiService.getLoanContractDetail(
        committeeId: committeeId,
        loanId: param.loanId,
        filterWithStatus: param.filter);
  }

  @override
  Future<TransferCreditPointResponseModel> transferCreditPointToAllMember(
      String committeeId, TransferCreditRequestModel param) {
    return apiService.transferPointToAllMember(
        committeeId: committeeId, request: param);
  }

  @override
  Future<TransferCreditPointResponseModel> transferCreditPointToOneMember(
      String committeeId, TransferCreditRequestModel param) {
    return apiService.transferPointToOneMember(
        committeeId: committeeId, request: param);
  }

  @override
  Future<CollectCashResponseModel> collectCashFromMember(String committeeId,
      CollectCashParam param, CollectCashRequestModel request) {
    return apiService.collectCash(
        committeeId: committeeId,
        loanId: param.loanId,
        loanDetailId: param.loanDetailId,
        request: request);
  }

  @override
  Future<CollectCashDetailResponseModel> collectCashDetail(
      String committeeId, CollectCashParam param) {
    return apiService.collectCashPrepare(
        committeeId: committeeId,
        loanId: param.loanId,
        loanDetailId: param.loanDetailId);
  }

  @override
  Future requestToken() {
    return apiService.getOneTimeToken();
  }
}
