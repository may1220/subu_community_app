import 'package:json_annotation/json_annotation.dart';

import '../../../app/data/models/errors_model.dart';

part 'forgot_pin_model.g.dart';

@JsonSerializable()
class ForgotPinDataModel {
  @JsonKey(name: 'relatedCSPhone')
  final String? relatedCSPhone;

  ForgotPinDataModel({this.relatedCSPhone});
  factory ForgotPinDataModel.fromJson(Map<String, dynamic> json) =>
      _$ForgotPinDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$ForgotPinDataModelToJson(this);
}

@JsonSerializable()
class ForgotPinPayloadModel {
  @JsonKey(name: 'data')
  final ForgotPinDataModel? data;

  ForgotPinPayloadModel({this.data});
  factory ForgotPinPayloadModel.fromJson(Map<String, dynamic> json) =>
      _$ForgotPinPayloadModelFromJson(json);
  Map<String, dynamic> toJson() => _$ForgotPinPayloadModelToJson(this);
}

@JsonSerializable()
class ForgotPinModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'error')
  final ErrorsModel? error;
  @JsonKey(name: 'payload')
  final ForgotPinPayloadModel? payload;

  ForgotPinModel({this.status, this.statusCode, this.error, this.payload});
  factory ForgotPinModel.fromJson(Map<String, dynamic> json) =>
      _$ForgotPinModelFromJson(json);
  Map<String, dynamic> toJson() => _$ForgotPinModelToJson(this);
}
