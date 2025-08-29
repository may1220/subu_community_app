// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_profile_upload_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MemberProfileUploadModel _$MemberProfileUploadModelFromJson(
        Map<String, dynamic> json) =>
    MemberProfileUploadModel(
      json['status'] as String?,
      json['status_code'] as int?,
      json['errors'] == null
          ? null
          : ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      json['payload'] == null
          ? null
          : MemberProfileUploadPayloadModel.fromJson(
              json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MemberProfileUploadModelToJson(
        MemberProfileUploadModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.payload,
    };

MemberProfileUploadPayloadModel _$MemberProfileUploadPayloadModelFromJson(
        Map<String, dynamic> json) =>
    MemberProfileUploadPayloadModel(
      json['data'] as String?,
    );

Map<String, dynamic> _$MemberProfileUploadPayloadModelToJson(
        MemberProfileUploadPayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
    };
