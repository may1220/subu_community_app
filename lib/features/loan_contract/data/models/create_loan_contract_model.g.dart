// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_loan_contract_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateLoanContractResponseModel _$CreateLoanContractResponseModelFromJson(
        Map<String, dynamic> json) =>
    CreateLoanContractResponseModel(
      json['status'] as String?,
      json['status_code'] as int?,
      ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CreateLoanContractResponseModelToJson(
        CreateLoanContractResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
    };
