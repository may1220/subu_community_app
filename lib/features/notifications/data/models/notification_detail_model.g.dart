// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotiDetailPayloadModel _$NotiDetailPayloadModelFromJson(
        Map<String, dynamic> json) =>
    NotiDetailPayloadModel(
      NotiModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NotiDetailPayloadModelToJson(
        NotiDetailPayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

NotiDetailModel _$NotiDetailModelFromJson(Map<String, dynamic> json) =>
    NotiDetailModel(
      json['status'] as String?,
      json['status_code'] as int?,
      ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      NotiDetailPayloadModel.fromJson(json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NotiDetailModelToJson(NotiDetailModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.notiPayload,
    };
