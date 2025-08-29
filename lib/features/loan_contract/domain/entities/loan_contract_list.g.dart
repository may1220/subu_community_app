// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loan_contract_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoanContract _$LoanContractFromJson(Map<String, dynamic> json) => LoanContract(
      id: json['_id'] as String?,
      loanId: json['loan_id'] as String?,
      committeeId: json['committee_id'] as String?,
      contractDate: json['contract_date'] as String?,
      payBackDate: json['pay_back_date'] as String?,
      memberCount: json['total_members'] as int?,
      isClosed: json['is_closed'] as bool?,
      lentCreditPoint: json['lent_credit_point'] as int?,
      lostRate: (json['lost_rate'] as num?)?.toDouble(),
      status: json['status'] as String?,
      createdBy: json['created_by'] as String?,
    );

Map<String, dynamic> _$LoanContractToJson(LoanContract instance) =>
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

LoanContractListPayload _$LoanContractListPayloadFromJson(
        Map<String, dynamic> json) =>
    LoanContractListPayload(
      data: (json['data'] as List<dynamic>)
          .map((e) => LoanContract.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: json['metadata'] == null
          ? null
          : Metadata.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoanContractListPayloadToJson(
        LoanContractListPayload instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

LoanContractListResponse _$LoanContractListResponseFromJson(
        Map<String, dynamic> json) =>
    LoanContractListResponse(
      LoanContractListPayload.fromJson(json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoanContractListResponseToJson(
        LoanContractListResponse instance) =>
    <String, dynamic>{
      'payload': instance.payload,
    };
