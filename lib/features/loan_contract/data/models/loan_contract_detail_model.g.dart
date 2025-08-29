// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loan_contract_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MemberModel _$MemberModelFromJson(Map<String, dynamic> json) => MemberModel(
      json['_id'] as String,
      json['member_id'] as String,
      json['mm_name'] as String,
      json['status'] as String?,
    );

Map<String, dynamic> _$MemberModelToJson(MemberModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'member_id': instance.memberId,
      'mm_name': instance.mmName,
      'status': instance.status,
    };

CountModel _$CountModelFromJson(Map<String, dynamic> json) => CountModel(
      json['to transfer'] as int?,
      json['to collect'] as int?,
      json['paid'] as int?,
      json['lost'] as int?,
    );

Map<String, dynamic> _$CountModelToJson(CountModel instance) =>
    <String, dynamic>{
      'to transfer': instance.toTransferCount,
      'to collect': instance.toCollectCount,
      'paid': instance.paidCount,
      'lost': instance.lostCount,
    };

DonorObjectModel _$DonorObjectModelFromJson(Map<String, dynamic> json) =>
    DonorObjectModel(
      amount: json['amount'] as int?,
      donorId: json['donor_id'] as String?,
      donorName: json['donor_name'] as String?,
    );

Map<String, dynamic> _$DonorObjectModelToJson(DonorObjectModel instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'donor_name': instance.donorName,
      'donor_id': instance.donorId,
    };

ContractDetailModel _$ContractDetailModelFromJson(Map<String, dynamic> json) =>
    ContractDetailModel(
      json['borrowed_credit_point'] as int?,
      json['used_credit_point'] as int?,
      json['payback_credit_point'] as int?,
      json['payback_cash_amount'] as int?,
      json['payback_date'] as String?,
      json['status'] as String?,
      json['_id'] as String?,
      json['member'] == null
          ? null
          : MemberModel.fromJson(json['member'] as Map<String, dynamic>),
      json['created_at'] as String?,
    );

Map<String, dynamic> _$ContractDetailModelToJson(
        ContractDetailModel instance) =>
    <String, dynamic>{
      'borrowed_credit_point': instance.borrowedCreditPoint,
      'used_credit_point': instance.usedCreditPoint,
      'payback_credit_point': instance.paybackCreditPoint,
      'payback_cash_amount': instance.paybackCashAmount,
      'payback_date': instance.paybackDate,
      'status': instance.status,
      '_id': instance.id,
      'member': instance.member,
      'created_at': instance.createdAt,
    };

LoanContractDetailDataModel _$LoanContractDetailDataModelFromJson(
        Map<String, dynamic> json) =>
    LoanContractDetailDataModel(
      json['_id'] as String?,
      json['ref_id'] as String?,
      (json['lost_rate_percent'] as num?)?.toDouble(),
      json['lent_credit_point'] as int?,
      json['cash_collection_date'] as String?,
      (json['contract_detail'] as List<dynamic>?)
          ?.map((e) => ContractDetailModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['status'] as String?,
      json['total_members'] as int?,
      json['count'] == null
          ? null
          : CountModel.fromJson(json['count'] as Map<String, dynamic>),
      json['created_at'] as String?,
    );

Map<String, dynamic> _$LoanContractDetailDataModelToJson(
        LoanContractDetailDataModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'ref_id': instance.refId,
      'lent_credit_point': instance.lentCreditPoint,
      'cash_collection_date': instance.cashCollectionDate,
      'contract_detail': instance.contractDetail,
      'status': instance.status,
      'total_members': instance.totalMembers,
      'count': instance.count,
      'lost_rate_percent': instance.lostRatePercent,
      'created_at': instance.createdAt,
    };

LoanContractDetailPayloadModel _$LoanContractDetailPayloadModelFromJson(
        Map<String, dynamic> json) =>
    LoanContractDetailPayloadModel(
      data: LoanContractDetailDataModel.fromJson(
          json['data'] as Map<String, dynamic>),
      metadata: json['metadata'] == null
          ? null
          : MetadataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoanContractDetailPayloadModelToJson(
        LoanContractDetailPayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

LoanContractDetailResponseModel _$LoanContractDetailResponseModelFromJson(
        Map<String, dynamic> json) =>
    LoanContractDetailResponseModel(
      json['status'] as String?,
      json['status_code'] as int?,
      ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      LoanContractDetailPayloadModel.fromJson(
          json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoanContractDetailResponseModelToJson(
        LoanContractDetailResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.payload,
    };
