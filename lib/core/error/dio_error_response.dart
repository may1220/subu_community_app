import 'package:json_annotation/json_annotation.dart';

part 'dio_error_response.g.dart';

@JsonSerializable()
class ErrorData {
  @JsonKey(name: 'is_token_expired')
  final bool? isTokenExpired;
  @JsonKey(name: 'is_deactivated')
  final bool? isDeactivated;
  @JsonKey(name: 'is_attempt_exceeded')
  final bool? isAttemptExceeded;

  ErrorData({this.isTokenExpired, this.isDeactivated, this.isAttemptExceeded});

  factory ErrorData.fromJson(Map<String, dynamic> json) =>
      _$ErrorDataFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorDataToJson(this);
}

@JsonSerializable()
class Errors {
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'data')
  final ErrorData? data;

  Errors({this.message, this.data});

  factory Errors.fromJson(Map<String, dynamic> json) => _$ErrorsFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorsToJson(this);
}

@JsonSerializable()
class DioErrorResponse {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final Errors? error;

  DioErrorResponse({this.status, this.statusCode, this.error});
  factory DioErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$DioErrorResponseFromJson(json);
  Map<String, dynamic> toJson() => _$DioErrorResponseToJson(this);
}
