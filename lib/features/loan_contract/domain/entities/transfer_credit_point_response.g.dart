// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_credit_point_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TransferCreditPointResponse _$TransferCreditPointResponseFromJson(
        Map<String, dynamic> json) =>
    TransferCreditPointResponse(
      json['status'] as String?,
      json['status_code'] as int?,
      Errors.fromJson(json['errors'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TransferCreditPointResponseToJson(
        TransferCreditPointResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
    };
