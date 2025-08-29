import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/app/data/models/metadata_model.dart';
part 'auth_response_model.g.dart';

@JsonSerializable()
class AuthUserModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'username')
  final String? username;
  @JsonKey(name: 'device_id')
  final String? deviceId;
  @JsonKey(name: 'mm_committee_name')
  final String? mmName;
  @JsonKey(name: 'en_committee_name')
  final String? enName;
  @JsonKey(name: 'address')
  final String? address;
  @JsonKey(name: 'credit_point')
  final int? creditPoint;

  factory AuthUserModel.fromJson(Map<String, dynamic> json) =>
      _$AuthUserModelFromJson(json);

  AuthUserModel({
    this.id,
    this.username,
    this.deviceId,
    this.mmName,
    this.enName,
    this.address,
    this.creditPoint,
  });

  Map<String, dynamic> toJson() => _$AuthUserModelToJson(this);
}

@JsonSerializable()
class AuthResponseDataModel {
  @JsonKey(name: 'access_token')
  final String? accessToken;
  @JsonKey(name: 'refresh_token')
  final String? refreshToken;
  @JsonKey(name: 'user_id')
  final String? userId;
  @JsonKey(name: 'user')
  final AuthUserModel? user;
  @JsonKey(name: 'is_first_login')
  final bool? isFirstLogin;

  factory AuthResponseDataModel.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseDataModelFromJson(json);

  AuthResponseDataModel(
      {this.accessToken,
      this.refreshToken,
      this.userId,
      this.user,
      this.isFirstLogin});

  Map<String, dynamic> toJson() => _$AuthResponseDataModelToJson(this);
}

@JsonSerializable()
class AuthResponsePayloadModel {
  @JsonKey(name: 'data')
  final AuthResponseDataModel? data;
  @JsonKey(name: 'metadata')
  final MetadataModel? metadata;

  AuthResponsePayloadModel({
    this.data,
    this.metadata,
  });
  factory AuthResponsePayloadModel.fromJson(Map<String, dynamic> json) =>
      _$AuthResponsePayloadModelFromJson(json);
  Map<String, dynamic> toJson() => _$AuthResponsePayloadModelToJson(this);
}

@JsonSerializable()
class AuthResponseModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'error')
  final ErrorsModel? error;
  @JsonKey(name: 'payload')
  final AuthResponsePayloadModel? payload;

  AuthResponseModel({this.status, this.statusCode, this.error, this.payload});
  factory AuthResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseModelFromJson(json);
  Map<String, dynamic> toJson() => _$AuthResponseModelToJson(this);
}
