// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'static_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StaticPageDataModel _$StaticPageDataModelFromJson(Map<String, dynamic> json) =>
    StaticPageDataModel(
      name: json['name'] as String?,
      content: json['content'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$StaticPageDataModelToJson(
        StaticPageDataModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'content': instance.content,
      'updated_at': instance.updatedAt,
    };

StaticPagePayloadModel _$StaticPagePayloadModelFromJson(
        Map<String, dynamic> json) =>
    StaticPagePayloadModel(
      data: json['data'] == null
          ? null
          : StaticPageDataModel.fromJson(json['data'] as Map<String, dynamic>),
      metadata: json['metadata'] == null
          ? null
          : MetadataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StaticPagePayloadModelToJson(
        StaticPagePayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

StaticPageResponseModel _$StaticPageResponseModelFromJson(
        Map<String, dynamic> json) =>
    StaticPageResponseModel(
      status: json['status'] as String?,
      statusCode: json['status_code'] as int?,
      error: json['error'] == null
          ? null
          : ErrorsModel.fromJson(json['error'] as Map<String, dynamic>),
      payload: json['payload'] == null
          ? null
          : StaticPagePayloadModel.fromJson(
              json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StaticPageResponseModelToJson(
        StaticPageResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'error': instance.error,
      'payload': instance.payload,
    };
