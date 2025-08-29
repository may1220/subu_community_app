// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loan_contract_precreate_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoanContractPrecreateMemberDataModel
    _$LoanContractPrecreateMemberDataModelFromJson(Map<String, dynamic> json) =>
        LoanContractPrecreateMemberDataModel(
          id: json['_id'] as String?,
          memberId: json['member_id'] as String?,
          mmName: json['mm_name'] as String?,
          loanAmount: json['loan_amount'] as int?,
          status: json['status'] as String?,
        );

Map<String, dynamic> _$LoanContractPrecreateMemberDataModelToJson(
        LoanContractPrecreateMemberDataModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'member_id': instance.memberId,
      'mm_name': instance.mmName,
      'loan_amount': instance.loanAmount,
      'status': instance.status,
    };

LoanContractPrecreateDataModel _$LoanContractPrecreateDataModelFromJson(
        Map<String, dynamic> json) =>
    LoanContractPrecreateDataModel(
      status: json['status'] as String?,
      message: json['message'] as String?,
      memberCount: json['member_count'] as int?,
      totalPoints: json['total_points'] as int?,
      pointsEachMember: json['points_each_member'] as int?,
      contractDate: json['contract_date'] as String?,
      paybackDate: json['payback_date'] as String?,
      members: (json['members'] as List<dynamic>?)
          ?.map((e) => LoanContractPrecreateMemberDataModel.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LoanContractPrecreateDataModelToJson(
        LoanContractPrecreateDataModel instance) =>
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

LoanContractPrecreatePayloadModel _$LoanContractPrecreatePayloadModelFromJson(
        Map<String, dynamic> json) =>
    LoanContractPrecreatePayloadModel(
      data: LoanContractPrecreateDataModel.fromJson(
          json['data'] as Map<String, dynamic>),
      metadata: json['metadata'] == null
          ? null
          : MetadataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoanContractPrecreatePayloadModelToJson(
        LoanContractPrecreatePayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

LoanContractPrecreateResponseModel _$LoanContractPrecreateResponseModelFromJson(
        Map<String, dynamic> json) =>
    LoanContractPrecreateResponseModel(
      json['status'] as String?,
      json['status_code'] as int?,
      ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      LoanContractPrecreatePayloadModel.fromJson(
          json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoanContractPrecreateResponseModelToJson(
        LoanContractPrecreateResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.payload,
    };
