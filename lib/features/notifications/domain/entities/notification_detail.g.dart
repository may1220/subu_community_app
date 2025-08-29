// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationDetail _$NotificationDetailFromJson(Map<String, dynamic> json) =>
    NotificationDetail(
      id: json['id'] as String,
      title: json['title'] as String?,
      body: json['body'] as String?,
      isRead: json['isRead'] as bool?,
      createdAt: json['createdAt'] as String?,
      type: json['type'] as String?,
    );

Map<String, dynamic> _$NotificationDetailToJson(NotificationDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'isRead': instance.isRead,
      'title': instance.title,
      'body': instance.body,
      'createdAt': instance.createdAt,
    };
