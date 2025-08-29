// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_pin_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ForgotPinDataModel _$ForgotPinDataModelFromJson(Map<String, dynamic> json) =>
    ForgotPinDataModel(
      relatedCSPhone: json['relatedCSPhone'] as String?,
    );

Map<String, dynamic> _$ForgotPinDataModelToJson(ForgotPinDataModel instance) =>
    <String, dynamic>{
      'relatedCSPhone': instance.relatedCSPhone,
    };

ForgotPinPayloadModel _$ForgotPinPayloadModelFromJson(
        Map<String, dynamic> json) =>
    ForgotPinPayloadModel(
      data: json['data'] == null
          ? null
          : ForgotPinDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ForgotPinPayloadModelToJson(
        ForgotPinPayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

ForgotPinModel _$ForgotPinModelFromJson(Map<String, dynamic> json) =>
    ForgotPinModel(
      status: json['status'] as String?,
      statusCode: json['status_code'] as int?,
      error: json['error'] == null
          ? null
          : ErrorsModel.fromJson(json['error'] as Map<String, dynamic>),
      payload: json['payload'] == null
          ? null
          : ForgotPinPayloadModel.fromJson(
              json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ForgotPinModelToJson(ForgotPinModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'error': instance.error,
      'payload': instance.payload,
    };
