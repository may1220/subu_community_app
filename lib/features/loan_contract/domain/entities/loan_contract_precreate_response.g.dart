// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loan_contract_precreate_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoanContractPrecreateMemberData _$LoanContractPrecreateMemberDataFromJson(
        Map<String, dynamic> json) =>
    LoanContractPrecreateMemberData(
      id: json['_id'] as String?,
      memberId: json['member_id'] as String?,
      mmName: json['mm_name'] as String?,
      loanAmount: json['loan_amount'] as int?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$LoanContractPrecreateMemberDataToJson(
        LoanContractPrecreateMemberData instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'member_id': instance.memberId,
      'mm_name': instance.mmName,
      'loan_amount': instance.loanAmount,
      'status': instance.status,
    };

LoanContractPrecreateData _$LoanContractPrecreateDataFromJson(
        Map<String, dynamic> json) =>
    LoanContractPrecreateData(
      status: json['status'] as String?,
      message: json['message'] as String?,
      memberCount: json['member_count'] as int?,
      totalPoints: json['total_points'] as int?,
      pointsEachMember: json['points_each_member'] as int?,
      contractDate: json['contract_date'] as String?,
      paybackDate: json['payback_date'] as String?,
      members: (json['members'] as List<dynamic>?)
          ?.map((e) => LoanContractPrecreateMemberData.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LoanContractPrecreateDataToJson(
        LoanContractPrecreateData instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'member_count': instance.memberCount,
      'total_points': instance.totalPoints,
      'points_each_member': instance.pointsEachMember,
      'contract_date': instance.contractDate,
      'payback_date': instance.paybackDate,
      'members': instance.members,
    };

LoanContractPrecreatePayload _$LoanContractPrecreatePayloadFromJson(
        Map<String, dynamic> json) =>
    LoanContractPrecreatePayload(
      data: LoanContractPrecreateData.fromJson(
          json['data'] as Map<String, dynamic>),
      metadata: json['metadata'] == null
          ? null
          : Metadata.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoanContractPrecreatePayloadToJson(
        LoanContractPrecreatePayload instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

LoanContractPrecreateResponse _$LoanContractPrecreateResponseFromJson(
        Map<String, dynamic> json) =>
    LoanContractPrecreateResponse(
      LoanContractPrecreatePayload.fromJson(
          json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoanContractPrecreateResponseToJson(
        LoanContractPrecreateResponse instance) =>
    <String, dynamic>{
      'payload': instance.payload,
    };
