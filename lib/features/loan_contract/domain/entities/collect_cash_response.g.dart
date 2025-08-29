// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collect_cash_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CollectCashResponse _$CollectCashResponseFromJson(Map<String, dynamic> json) =>
    CollectCashResponse(
      json['status'] as String?,
      json['status_code'] as int?,
      Errors.fromJson(json['errors'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CollectCashResponseToJson(
        CollectCashResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
    };
