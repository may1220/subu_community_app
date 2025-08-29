import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/invoice/domain/entities/member_profile.dart';

import '../../../app/data/models/errors_model.dart';
import '../../../app/domain/entities/metadata.dart';
part 'member_profile_model.g.dart';

@JsonSerializable()
class CommitteeModel extends Equatable {
  @JsonKey(name: '_id')
  final String? id;

  @JsonKey(name: 'code')
  final String? code;

  @JsonKey(name: 'username')
  final String? userName;

  @JsonKey(name: 'mm_village_name')
  final String? mmVillageName;
  @JsonKey(name: 'en_village_name')
  final String? enVillageName;

  const CommitteeModel({
    required this.id,
    required this.code,
    required this.userName,
    required this.mmVillageName,
    required this.enVillageName,
  });

  factory CommitteeModel.fromJson(Map<String, dynamic> json) =>
      _$CommitteeModelFromJson(json);

  /// Connect the generated [_$PersonToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$CommitteeModelToJson(this);

  @override
  List<Object?> get props => [
        id,
        code,
        userName,
        mmVillageName,
        enVillageName,
      ];
}

@JsonSerializable()
class MemberProfileModel extends MemberProfile {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: 'member_id')
  final String memberId;
  @JsonKey(name: 'mm_name')
  final String mmName;
  @JsonKey(name: 'nrc_no')
  final String? nrcNo;
  @JsonKey(name: 'phone_no')
  final String? phoneNo;
  @JsonKey(name: 'profile_img_path')
  final String? profileImgPath;
  @JsonKey(name: 'credit_point')
  final int? creditPoint;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'committee')
  final CommitteeModel? committee;
  @JsonKey(name: 'region')
  final RegionModel? region;
  @JsonKey(name: 'township')
  final TownshipModel? township;
  @JsonKey(name: 'village_tract')
  final VillageTractModel? villageTract;
  factory MemberProfileModel.fromJson(Map<String, dynamic> json) =>
      _$MemberProfileModelFromJson(json);

  MemberProfileModel({
    required this.committee,
    required this.creditPoint,
    required this.region,
    required this.township,
    required this.villageTract,
    required this.id,
    required this.memberId,
    required this.mmName,
    required this.nrcNo,
    required this.phoneNo,
    required this.profileImgPath,
    required this.status,
  }) : super(
          id: id,
          memberId: memberId,
          mmName: mmName,
          phoneNo: phoneNo,
          profileImgPath: profileImgPath,
          status: status,
          nrcNo: nrcNo,
          creditPoints: creditPoint,
          addressMmName:
              '${villageTract?.mmName} ${committee?.mmVillageName} ${township?.mmName} ',
          addressEnName:
              '${villageTract?.enName}, ${committee?.enVillageName}, ${township?.enName} ',
        );
  Map<String, dynamic> toJson() => _$MemberProfileModelToJson(this);
}

@JsonSerializable()
class RegionModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'mm_name')
  final String? mmName;
  @JsonKey(name: 'en_name')
  final String enName;
  @JsonKey(name: 'code')
  final String? code;
  RegionModel(this.id, this.mmName, this.enName, this.code);

  factory RegionModel.fromJson(Map<String, dynamic> json) =>
      _$RegionModelFromJson(json);
  Map<String, dynamic> toJson() => _$RegionModelToJson(this);
}

@JsonSerializable()
class TownshipModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'mm_name')
  final String? mmName;
  @JsonKey(name: 'en_name')
  final String enName;
  @JsonKey(name: 'code')
  final String? code;
  @JsonKey(name: 'region_id')
  final String? regionId;
  TownshipModel(this.id, this.mmName, this.enName, this.code, this.regionId);

  factory TownshipModel.fromJson(Map<String, dynamic> json) =>
      _$TownshipModelFromJson(json);
  Map<String, dynamic> toJson() => _$TownshipModelToJson(this);
}

@JsonSerializable()
class VillageTractModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'mm_name')
  final String? mmName;
  @JsonKey(name: 'en_name')
  final String enName;
  @JsonKey(name: 'code')
  final String? code;
  @JsonKey(name: 'region_id')
  final String? regionId;
  @JsonKey(name: 'township_id')
  final String? townshipId;
  VillageTractModel(this.id, this.mmName, this.enName, this.code, this.regionId,
      this.townshipId);

  factory VillageTractModel.fromJson(Map<String, dynamic> json) =>
      _$VillageTractModelFromJson(json);
  Map<String, dynamic> toJson() => _$VillageTractModelToJson(this);
}

@JsonSerializable()
class MemberProfilePayloadModel {
  @JsonKey(name: 'data')
  final MemberProfileModel data;
  @JsonKey(name: 'metadata')
  final Metadata? metadata;

  MemberProfilePayloadModel({required this.data, required this.metadata});

  factory MemberProfilePayloadModel.fromJson(Map<String, dynamic> json) =>
      _$MemberProfilePayloadModelFromJson(json);
  Map<String, dynamic> toJson() => _$MemberProfilePayloadModelToJson(this);
}

@JsonSerializable()
class MemberProfileResponseModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel? errors;
  @JsonKey(name: 'payload')
  final MemberProfilePayloadModel? payload;
  MemberProfileResponseModel(
      this.status, this.statusCode, this.errors, this.payload);

  factory MemberProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MemberProfileResponseModelFromJson(json);
  Map<String, dynamic> toJson() => _$MemberProfileResponseModelToJson(this);
}
