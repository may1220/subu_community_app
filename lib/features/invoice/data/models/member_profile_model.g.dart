// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CommitteeModel _$CommitteeModelFromJson(Map<String, dynamic> json) =>
    CommitteeModel(
      id: json['_id'] as String?,
      code: json['code'] as String?,
      userName: json['username'] as String?,
      mmVillageName: json['mm_village_name'] as String?,
      enVillageName: json['en_village_name'] as String?,
    );

Map<String, dynamic> _$CommitteeModelToJson(CommitteeModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'code': instance.code,
      'username': instance.userName,
      'mm_village_name': instance.mmVillageName,
      'en_village_name': instance.enVillageName,
    };

MemberProfileModel _$MemberProfileModelFromJson(Map<String, dynamic> json) =>
    MemberProfileModel(
      committee: json['committee'] == null
          ? null
          : CommitteeModel.fromJson(json['committee'] as Map<String, dynamic>),
      creditPoint: json['credit_point'] as int?,
      region: json['region'] == null
          ? null
          : RegionModel.fromJson(json['region'] as Map<String, dynamic>),
      township: json['township'] == null
          ? null
          : TownshipModel.fromJson(json['township'] as Map<String, dynamic>),
      villageTract: json['village_tract'] == null
          ? null
          : VillageTractModel.fromJson(
              json['village_tract'] as Map<String, dynamic>),
      id: json['_id'] as String,
      memberId: json['member_id'] as String,
      mmName: json['mm_name'] as String,
      nrcNo: json['nrc_no'] as String?,
      phoneNo: json['phone_no'] as String?,
      profileImgPath: json['profile_img_path'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$MemberProfileModelToJson(MemberProfileModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'member_id': instance.memberId,
      'mm_name': instance.mmName,
      'nrc_no': instance.nrcNo,
      'phone_no': instance.phoneNo,
      'profile_img_path': instance.profileImgPath,
      'credit_point': instance.creditPoint,
      'status': instance.status,
      'committee': instance.committee,
      'region': instance.region,
      'township': instance.township,
      'village_tract': instance.villageTract,
    };

RegionModel _$RegionModelFromJson(Map<String, dynamic> json) => RegionModel(
      json['_id'] as String?,
      json['mm_name'] as String?,
      json['en_name'] as String,
      json['code'] as String?,
    );

Map<String, dynamic> _$RegionModelToJson(RegionModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'mm_name': instance.mmName,
      'en_name': instance.enName,
      'code': instance.code,
    };

TownshipModel _$TownshipModelFromJson(Map<String, dynamic> json) =>
    TownshipModel(
      json['_id'] as String?,
      json['mm_name'] as String?,
      json['en_name'] as String,
      json['code'] as String?,
      json['region_id'] as String?,
    );

Map<String, dynamic> _$TownshipModelToJson(TownshipModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'mm_name': instance.mmName,
      'en_name': instance.enName,
      'code': instance.code,
      'region_id': instance.regionId,
    };

VillageTractModel _$VillageTractModelFromJson(Map<String, dynamic> json) =>
    VillageTractModel(
      json['_id'] as String?,
      json['mm_name'] as String?,
      json['en_name'] as String,
      json['code'] as String?,
      json['region_id'] as String?,
      json['township_id'] as String?,
    );

Map<String, dynamic> _$VillageTractModelToJson(VillageTractModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'mm_name': instance.mmName,
      'en_name': instance.enName,
      'code': instance.code,
      'region_id': instance.regionId,
      'township_id': instance.townshipId,
    };

MemberProfilePayloadModel _$MemberProfilePayloadModelFromJson(
        Map<String, dynamic> json) =>
    MemberProfilePayloadModel(
      data: MemberProfileModel.fromJson(json['data'] as Map<String, dynamic>),
      metadata: json['metadata'] == null
          ? null
          : Metadata.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MemberProfilePayloadModelToJson(
        MemberProfilePayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

MemberProfileResponseModel _$MemberProfileResponseModelFromJson(
        Map<String, dynamic> json) =>
    MemberProfileResponseModel(
      json['status'] as String?,
      json['status_code'] as int?,
      json['errors'] == null
          ? null
          : ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      json['payload'] == null
          ? null
          : MemberProfilePayloadModel.fromJson(
              json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MemberProfileResponseModelToJson(
        MemberProfileResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.payload,
    };
