// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_loan_contract_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateLoanContractResponse _$CreateLoanContractResponseFromJson(
        Map<String, dynamic> json) =>
    CreateLoanContractResponse(
      json['status'] as String?,
      json['status_code'] as int?,
      Errors.fromJson(json['errors'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CreateLoanContractResponseToJson(
        CreateLoanContractResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
    };
