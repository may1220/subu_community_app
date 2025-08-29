// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loan_contract_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoanContractModel _$LoanContractModelFromJson(Map<String, dynamic> json) =>
    LoanContractModel(
      json['_id'] as String?,
      json['loan_id'] as String?,
      json['committee_id'] as String?,
      json['contract_date'] as String?,
      json['pay_back_date'] as String?,
      json['is_closed'] as bool?,
      json['total_members'] as int?,
      json['lent_credit_point'] as int?,
      (json['lost_rate'] as num?)?.toDouble(),
      json['status'] as String?,
      json['created_by'] as String?,
    );

Map<String, dynamic> _$LoanContractModelToJson(LoanContractModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'loan_id': instance.loanId,
      'committee_id': instance.committeeId,
      'contract_date': instance.contractDate,
      'pay_back_date': instance.payBackDate,
      'total_members': instance.memberCount,
      'is_closed': instance.isClosed,
      'lent_credit_point': instance.lentCreditPoint,
      'lost_rate': instance.lostRate,
      'status': instance.status,
      'created_by': instance.createdBy,
    };

LoanContractListPayloadModel _$LoanContractListPayloadModelFromJson(
        Map<String, dynamic> json) =>
    LoanContractListPayloadModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => LoanContractModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: json['metadata'] == null
          ? null
          : MetadataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoanContractListPayloadModelToJson(
        LoanContractListPayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

LoanContractListResponseModel _$LoanContractListResponseModelFromJson(
        Map<String, dynamic> json) =>
    LoanContractListResponseModel(
      json['status'] as String?,
      json['status_code'] as int?,
      ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      LoanContractListPayloadModel.fromJson(
          json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoanContractListResponseModelToJson(
        LoanContractListResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.payload,
    };
