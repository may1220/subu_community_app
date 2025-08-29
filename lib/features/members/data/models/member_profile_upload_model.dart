import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
part 'member_profile_upload_model.g.dart';

@JsonSerializable()
class MemberProfileUploadModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel? errors;
  @JsonKey(name: 'payload')
  final MemberProfileUploadPayloadModel? payload;
  MemberProfileUploadModel(
      this.status, this.statusCode, this.errors, this.payload);

  factory MemberProfileUploadModel.fromJson(Map<String, dynamic> json) =>
      _$MemberProfileUploadModelFromJson(json);
  Map<String, dynamic> toJson() => _$MemberProfileUploadModelToJson(this);
}

@JsonSerializable()
class MemberProfileUploadPayloadModel {
  @JsonKey(name: 'data')
  final String? data;
  MemberProfileUploadPayloadModel(this.data);

  factory MemberProfileUploadPayloadModel.fromJson(Map<String, dynamic> json) =>
      _$MemberProfileUploadPayloadModelFromJson(json);
  Map<String, dynamic> toJson() =>
      _$MemberProfileUploadPayloadModelToJson(this);
}
