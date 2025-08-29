import 'package:dartz/dartz.dart';
import 'package:vshop/core/utils/core_mapper.dart';
import 'package:vshop/features/app/data/mapper/mapper.dart';
import 'package:vshop/features/loan_contract/data/models/collect_cash_detail_response_model.dart';
import 'package:vshop/features/loan_contract/data/models/collect_cash_response_model.dart';
import 'package:vshop/features/loan_contract/data/models/create_loan_contract_model.dart';
import 'package:vshop/features/loan_contract/data/models/loan_contract_detail_model.dart';
import 'package:vshop/features/loan_contract/data/models/loan_contract_list_model.dart';
import 'package:vshop/features/loan_contract/data/models/loan_contract_precreate_response_model.dart';
import 'package:vshop/features/loan_contract/data/models/transfer_credit_point_response_model.dart';
import 'package:vshop/features/loan_contract/domain/entities/collect_cash_detail_response.dart';
import 'package:vshop/features/loan_contract/domain/entities/collect_cash_response.dart';
import 'package:vshop/features/loan_contract/domain/entities/create_loan_contract_response.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_detail.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_list.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_precreate_response.dart';
import 'package:vshop/features/loan_contract/domain/entities/transfer_credit_point_response.dart';

class LoanContractListMapper
    implements
        CoreMapper<LoanContractListResponseModel, LoanContractListResponse> {
  @override
  LoanContractListResponse mapToDomain(LoanContractListResponseModel model) {
    return LoanContractListResponse(
        LoanContractListPayloadMapper().mapToDomain(model.payload));
  }

  @override
  LoanContractListResponseModel mapToModel(LoanContractListResponse domain) {
    // TODO: implement mapToModel
    throw UnimplementedError();
  }
}

class LoanContractListPayloadMapper
    implements
        CoreMapper<LoanContractListPayloadModel, LoanContractListPayload> {
  @override
  LoanContractListPayload mapToDomain(LoanContractListPayloadModel model) {
    return LoanContractListPayload(
        data:
            model.data.map((e) => LoanContractMapper().mapToDomain(e)).toList(),
        metadata: model.metadata == null
            ? null
            : Mapper.metadataFromModel(model.metadata!));
    //return LoanContractListPayload(data: data, metadata: metadata);
  }

  @override
  LoanContractListPayloadModel mapToModel(LoanContractListPayload domain) {
    // TODO: implement mapToModel
    throw UnimplementedError();
  }
}

class LoanContractMapper
    implements CoreMapper<LoanContractModel, LoanContract> {
  @override
  LoanContract mapToDomain(LoanContractModel model) {
    return LoanContract(
        id: model.id,
        loanId: model.loanId,
        committeeId: model.committeeId,
        contractDate: model.contractDate,
        payBackDate: model.payBackDate,
        isClosed: model.isClosed,
        memberCount: model.memberCount,
        lentCreditPoint: model.lentCreditPoint,
        lostRate: model.lostRate,
        status: model.status,
        createdBy: model.status);
  }

  @override
  LoanContractModel mapToModel(LoanContract domain) {
    // TODO: implement mapToModel
    throw UnimplementedError();
  }
}

class LoanContractPreCreateMapper
    implements
        CoreMapper<LoanContractPrecreateResponseModel,
            LoanContractPrecreateResponse> {
  @override
  LoanContractPrecreateResponse mapToDomain(
      LoanContractPrecreateResponseModel model) {
    return LoanContractPrecreateResponse(LoanContractPrecreatePayload(
        data: LoanContractPrecreateData(
            message: model.payload.data.message,
            status: model.payload.data.status,
            memberCount: model.payload.data.memberCount,
            totalPoints: model.payload.data.totalPoints,
            pointsEachMember: model.payload.data.pointsEachMember,
            contractDate: model.payload.data.contractDate,
            paybackDate: model.payload.data.paybackDate,
            members: model.payload.data.members == null
                ? null
                : model.payload.data.members!
                    .map((e) => LoanContractPrecreateMemberData(
                        id: e.id,
                        memberId: e.memberId,
                        mmName: e.mmName,
                        loanAmount: e.loanAmount,
                        status: e.status))
                    .toList()),
        metadata: null));
  }

  @override
  LoanContractPrecreateResponseModel mapToModel(
      LoanContractPrecreateResponse domain) {
    // TODO: implement mapToModel
    throw UnimplementedError();
  }
}

class CreateLoanContractMapper
    implements
        CoreMapper<CreateLoanContractResponseModel,
            CreateLoanContractResponse> {
  @override
  CreateLoanContractResponse mapToDomain(
      CreateLoanContractResponseModel model) {
    return CreateLoanContractResponse(
        model.status, model.statusCode, Mapper.errorFromModel(model.errors));
  }

  @override
  CreateLoanContractResponseModel mapToModel(
      CreateLoanContractResponse domain) {
    // TODO: implement mapToModel
    throw UnimplementedError();
  }
}

class TransferCreditMapper
    implements
        CoreMapper<TransferCreditPointResponseModel,
            TransferCreditPointResponse> {
  @override
  TransferCreditPointResponse mapToDomain(
      TransferCreditPointResponseModel model) {
    return TransferCreditPointResponse(
        model.status, model.statusCode, Mapper.errorFromModel(model.errors));
  }

  @override
  TransferCreditPointResponseModel mapToModel(
      TransferCreditPointResponse domain) {
    // TODO: implement mapToModel
    throw UnimplementedError();
  }
}

class CollectCashMapper
    implements CoreMapper<CollectCashResponseModel, CollectCashResponse> {
  @override
  CollectCashResponse mapToDomain(CollectCashResponseModel model) {
    return CollectCashResponse(
        model.status, model.statusCode, Mapper.errorFromModel(model.errors));
  }

  @override
  CollectCashResponseModel mapToModel(CollectCashResponse domain) {
    // TODO: implement mapToModel
    throw UnimplementedError();
  }
}

class CollectCashDetailMapper
    implements
        CoreMapper<CollectCashDetailResponseModel, CollectCashDetailResponse> {
  @override
  CollectCashDetailResponse mapToDomain(CollectCashDetailResponseModel model) {
    return CollectCashDetailResponse(
        remainingBalance: model.payload.data.remainingBalance,
        cashToCollect: model.payload.data.cashToCollect,
        lentCreditPoint: model.payload.data.lentCreditPoint);
  }

  @override
  CollectCashDetailResponseModel mapToModel(CollectCashDetailResponse domain) {
    // TODO: implement mapToModel
    throw UnimplementedError();
  }
}

class LoanContractDetailMapper
    implements
        CoreMapper<LoanContractDetailResponseModel,
            LoanContractDetailResponse> {
  @override
  LoanContractDetailResponse mapToDomain(
      LoanContractDetailResponseModel model) {
    return LoanContractDetailResponse(
        id: model.payload.data.id,
        refId: model.payload.data.refId,
        lostRatePercent: model.payload.data.lostRatePercent,
        lentCreditPoint: model.payload.data.lentCreditPoint,
        cashCollectionDate: model.payload.data.cashCollectionDate,
        contractDetail: model.payload.data.contractDetail!
            .map((e) => ContractDetail(
                borrowedCreditPoint: e.borrowedCreditPoint,
                usedCreditPoint: e.usedCreditPoint,
                paybackCreditPoint: e.paybackCreditPoint,
                paybackCashAmount: e.paybackCashAmount,
                status: e.status,
                paybackDate: e.paybackDate,
                id: e.id,
                member: Member(
                  id: e.member!.id,
                  mmMemberName: e.member!.mmName,
                  memberId: e.member!.memberId,
                )))
            .toList(),
        status: model.payload.data.status,
        totalMembers: model.payload.data.totalMembers,
        createdAt: model.payload.data.createdAt,
        count: Count(
            toTransferCount: model.payload.data.count!.toTransferCount,
            toCollectCount: model.payload.data.count!.toCollectCount,
            paidCount: model.payload.data.count!.paidCount));
  }

  @override
  LoanContractDetailResponseModel mapToModel(
      LoanContractDetailResponse domain) {
    // TODO: implement mapToModel
    throw UnimplementedError();
  }
}
