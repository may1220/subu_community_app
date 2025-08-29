// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_credit_point_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TransferCreditPointResponseModel _$TransferCreditPointResponseModelFromJson(
        Map<String, dynamic> json) =>
    TransferCreditPointResponseModel(
      json['status'] as String?,
      json['status_code'] as int?,
      ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TransferCreditPointResponseModelToJson(
        TransferCreditPointResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
    };
