// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collect_cash_detail_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CollectCashDetailDataModel _$CollectCashDetailDataModelFromJson(
        Map<String, dynamic> json) =>
    CollectCashDetailDataModel(
      json['remaining_balance'] as int?,
      json['cash_to_collect'] as int?,
      json['lent_credit_point'] as int?,
    );

Map<String, dynamic> _$CollectCashDetailDataModelToJson(
        CollectCashDetailDataModel instance) =>
    <String, dynamic>{
      'remaining_balance': instance.remainingBalance,
      'cash_to_collect': instance.cashToCollect,
      'lent_credit_point': instance.lentCreditPoint,
    };

CollectCashDetailPayloadModel _$CollectCashDetailPayloadModelFromJson(
        Map<String, dynamic> json) =>
    CollectCashDetailPayloadModel(
      CollectCashDetailDataModel.fromJson(json['data'] as Map<String, dynamic>),
      json['metadata'] == null
          ? null
          : MetadataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CollectCashDetailPayloadModelToJson(
        CollectCashDetailPayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

CollectCashDetailResponseModel _$CollectCashDetailResponseModelFromJson(
        Map<String, dynamic> json) =>
    CollectCashDetailResponseModel(
      json['status'] as String?,
      json['status_code'] as int?,
      ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      CollectCashDetailPayloadModel.fromJson(
          json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CollectCashDetailResponseModelToJson(
        CollectCashDetailResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.payload,
    };
