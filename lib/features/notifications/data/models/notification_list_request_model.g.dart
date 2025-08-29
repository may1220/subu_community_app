// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_list_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotiListRequestModel _$NotiListRequestModelFromJson(
        Map<String, dynamic> json) =>
    NotiListRequestModel(
      pageSize: json['page_size'] as int?,
      pageNo: json['page_no'] as int?,
    );

Map<String, dynamic> _$NotiListRequestModelToJson(
        NotiListRequestModel instance) =>
    <String, dynamic>{
      'page_size': instance.pageSize,
      'page_no': instance.pageNo,
    };
