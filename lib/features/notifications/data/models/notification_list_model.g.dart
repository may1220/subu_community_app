// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TemplateModel _$TemplateModelFromJson(Map<String, dynamic> json) =>
    TemplateModel(
      title: json['title'] as String?,
      body: json['body'] as String?,
    );

Map<String, dynamic> _$TemplateModelToJson(TemplateModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'body': instance.body,
    };

NotiModel _$NotiModelFromJson(Map<String, dynamic> json) => NotiModel(
      id: json['_id'] as String?,
      receiverId: json['receiver_id'] as String?,
      type: json['type'] as String?,
      sendBy: json['send_by'] as String?,
      isRead: json['is_read'] as bool?,
      updatedAt: json['updated_at'] as String?,
      template: json['template'] == null
          ? null
          : TemplateModel.fromJson(json['template'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NotiModelToJson(NotiModel instance) => <String, dynamic>{
      '_id': instance.id,
      'receiver_id': instance.receiverId,
      'type': instance.type,
      'send_by': instance.sendBy,
      'updated_at': instance.updatedAt,
      'is_read': instance.isRead,
      'template': instance.template,
    };

NotiPayloadModel _$NotiPayloadModelFromJson(Map<String, dynamic> json) =>
    NotiPayloadModel(
      (json['data'] as List<dynamic>)
          .map((e) => NotiModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['metadata'] == null
          ? null
          : MetadataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NotiPayloadModelToJson(NotiPayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

NotiListModel _$NotiListModelFromJson(Map<String, dynamic> json) =>
    NotiListModel(
      json['status'] as String?,
      json['status_code'] as int?,
      ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      NotiPayloadModel.fromJson(json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NotiListModelToJson(NotiListModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.notiPayload,
    };
