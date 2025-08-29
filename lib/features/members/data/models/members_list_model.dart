import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/app/data/models/metadata_model.dart';

import 'committee_model.dart';
import 'position_model.dart';

part 'members_list_model.g.dart';

@JsonSerializable()
class CropTypeModel {
  @JsonKey(name: 'id')
  final int id;
  @JsonKey(name: 'name')
  final String name;

  CropTypeModel({
    required this.id,
    required this.name,
  });

  factory CropTypeModel.fromJson(Map<String, dynamic> json) =>
      _$CropTypeModelFromJson(json);

  Map<String, dynamic> toJson() => _$CropTypeModelToJson(this);
}

@JsonSerializable()
class FarmTypeModel {
  @JsonKey(name: 'id')
  final int id;
  @JsonKey(name: 'name')
  final String name;

  FarmTypeModel({
    required this.id,
    required this.name,
  });

  factory FarmTypeModel.fromJson(Map<String, dynamic> json) =>
      _$FarmTypeModelFromJson(json);

  Map<String, dynamic> toJson() => _$FarmTypeModelToJson(this);
}

@JsonSerializable()
class MemberDataModel {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: 'member_id')
  final String memberId;
  @JsonKey(name: 'mm_name')
  final String mmName;
  @JsonKey(name: 'nrc_no')
  final String? nrcNo;
  @JsonKey(name: 'farm_type')
  final FarmTypeModel? farmType;
  @JsonKey(name: 'phone_no')
  final String phoneNo;
  @JsonKey(name: 'profile_img_path')
  final String? profileImagePath;

  @JsonKey(name: 'point_total')
  final dynamic pointTotal;
  @JsonKey(name: 'status')
  final String status;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'position')
  final PositionModel position;

  @JsonKey(name: 'profileUrl')
  final String? profileUrl;

  factory MemberDataModel.fromJson(Map<String, dynamic> json) =>
      _$MemberDataModelFromJson(json);

  MemberDataModel({
    required this.id,
    required this.nrcNo,
    required this.farmType,
    required this.createdAt,
    required this.memberId,
    required this.mmName,
    required this.phoneNo,
    required this.profileImagePath,
    required this.status,
    required this.pointTotal,
    required this.position,
    this.profileUrl,
  });
  Map<String, dynamic> toJson() => _$MemberDataModelToJson(this);
}

@JsonSerializable()
class MemberListPayloadModel {
  @JsonKey(name: 'data')
  final List<MemberDataModel> data;
  @JsonKey(name: 'metadata')
  final MetadataModel? metadata;

  MemberListPayloadModel({required this.data, required this.metadata});

  factory MemberListPayloadModel.fromJson(Map<String, dynamic> json) =>
      _$MemberListPayloadModelFromJson(json);
  Map<String, dynamic> toJson() => _$MemberListPayloadModelToJson(this);
}

@JsonSerializable()
class MembersListModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel errors;
  @JsonKey(name: 'payload')
  final MemberListPayloadModel? payload;

  MembersListModel(this.status, this.statusCode, this.errors, this.payload);

  factory MembersListModel.fromJson(Map<String, dynamic> json) =>
      _$MembersListModelFromJson(json);
  Map<String, dynamic> toJson() => _$MembersListModelToJson(this);
}
