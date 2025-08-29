// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_request_param.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginRequestParam _$LoginRequestParamFromJson(Map<String, dynamic> json) =>
    LoginRequestParam(
      username: json['username'] as String?,
      pinCode: json['pin_code'] as String?,
      deviceId: json['device_id'] as String?,
    );

Map<String, dynamic> _$LoginRequestParamToJson(LoginRequestParam instance) =>
    <String, dynamic>{
      'username': instance.username,
      'pin_code': instance.pinCode,
      'device_id': instance.deviceId,
    };

LogoutRequestParam _$LogoutRequestParamFromJson(Map<String, dynamic> json) =>
    LogoutRequestParam(
      accessToken: json['access_token'] as String?,
      refreshToken: json['refresh_token'] as String?,
    );

Map<String, dynamic> _$LogoutRequestParamToJson(LogoutRequestParam instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'refresh_token': instance.refreshToken,
    };
