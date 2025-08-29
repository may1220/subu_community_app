// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dio_error_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErrorData _$ErrorDataFromJson(Map<String, dynamic> json) => ErrorData(
      isTokenExpired: json['is_token_expired'] as bool?,
      isDeactivated: json['is_deactivated'] as bool?,
      isAttemptExceeded: json['is_attempt_exceeded'] as bool?,
    );

Map<String, dynamic> _$ErrorDataToJson(ErrorData instance) => <String, dynamic>{
      'is_token_expired': instance.isTokenExpired,
      'is_deactivated': instance.isDeactivated,
      'is_attempt_exceeded': instance.isAttemptExceeded,
    };

Errors _$ErrorsFromJson(Map<String, dynamic> json) => Errors(
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ErrorData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ErrorsToJson(Errors instance) => <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };

DioErrorResponse _$DioErrorResponseFromJson(Map<String, dynamic> json) =>
    DioErrorResponse(
      status: json['status'] as String?,
      statusCode: json['status_code'] as int?,
      error: json['errors'] == null
          ? null
          : Errors.fromJson(json['errors'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DioErrorResponseToJson(DioErrorResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.error,
    };
