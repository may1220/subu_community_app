// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthUserModel _$AuthUserModelFromJson(Map<String, dynamic> json) =>
    AuthUserModel(
      id: json['_id'] as String?,
      username: json['username'] as String?,
      deviceId: json['device_id'] as String?,
      mmName: json['mm_committee_name'] as String?,
      enName: json['en_committee_name'] as String?,
      address: json['address'] as String?,
      creditPoint: json['credit_point'] as int?,
    );

Map<String, dynamic> _$AuthUserModelToJson(AuthUserModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'username': instance.username,
      'device_id': instance.deviceId,
      'mm_committee_name': instance.mmName,
      'en_committee_name': instance.enName,
      'address': instance.address,
      'credit_point': instance.creditPoint,
    };

AuthResponseDataModel _$AuthResponseDataModelFromJson(
        Map<String, dynamic> json) =>
    AuthResponseDataModel(
      accessToken: json['access_token'] as String?,
      refreshToken: json['refresh_token'] as String?,
      userId: json['user_id'] as String?,
      user: json['user'] == null
          ? null
          : AuthUserModel.fromJson(json['user'] as Map<String, dynamic>),
      isFirstLogin: json['is_first_login'] as bool?,
    );

Map<String, dynamic> _$AuthResponseDataModelToJson(
        AuthResponseDataModel instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'refresh_token': instance.refreshToken,
      'user_id': instance.userId,
      'user': instance.user,
      'is_first_login': instance.isFirstLogin,
    };

AuthResponsePayloadModel _$AuthResponsePayloadModelFromJson(
        Map<String, dynamic> json) =>
    AuthResponsePayloadModel(
      data: json['data'] == null
          ? null
          : AuthResponseDataModel.fromJson(
              json['data'] as Map<String, dynamic>),
      metadata: json['metadata'] == null
          ? null
          : MetadataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AuthResponsePayloadModelToJson(
        AuthResponsePayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

AuthResponseModel _$AuthResponseModelFromJson(Map<String, dynamic> json) =>
    AuthResponseModel(
      status: json['status'] as String?,
      statusCode: json['status_code'] as int?,
      error: json['error'] == null
          ? null
          : ErrorsModel.fromJson(json['error'] as Map<String, dynamic>),
      payload: json['payload'] == null
          ? null
          : AuthResponsePayloadModel.fromJson(
              json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AuthResponseModelToJson(AuthResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'error': instance.error,
      'payload': instance.payload,
    };
