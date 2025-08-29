// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collect_cash_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CollectCashResponseModel _$CollectCashResponseModelFromJson(
        Map<String, dynamic> json) =>
    CollectCashResponseModel(
      json['status'] as String?,
      json['status_code'] as int?,
      ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CollectCashResponseModelToJson(
        CollectCashResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
    };
