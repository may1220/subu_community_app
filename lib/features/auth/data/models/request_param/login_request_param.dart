import 'package:json_annotation/json_annotation.dart';
part 'login_request_param.g.dart';

@JsonSerializable()
class LoginRequestParam {
  @JsonKey(name: 'username')
  final String? username;
  @JsonKey(name: 'pin_code')
  final String? pinCode;
  @JsonKey(name: 'device_id')
  final String? deviceId;

  factory LoginRequestParam.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestParamFromJson(json);

  LoginRequestParam({this.username, this.pinCode, this.deviceId});
  Map<String, dynamic> toJson() => _$LoginRequestParamToJson(this);
}

@JsonSerializable()
class LogoutRequestParam {
  @JsonKey(name: 'access_token')
  final String? accessToken;
  @JsonKey(name: 'refresh_token')
  final String? refreshToken;

  factory LogoutRequestParam.fromJson(Map<String, dynamic> json) =>
      _$LogoutRequestParamFromJson(json);

  LogoutRequestParam({this.accessToken, this.refreshToken});

  Map<String, dynamic> toJson() => _$LogoutRequestParamToJson(this);
}
