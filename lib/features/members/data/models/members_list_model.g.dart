// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'members_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************
CropTypeModel _$CropTypeModelFromJson(Map<String, dynamic> json) =>
    CropTypeModel(
      id: json['id'] as int,
      name: json['name'] as String,
    );

Map<String, dynamic> _$CropTypeModelToJson(CropTypeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };
FarmTypeModel _$FarmTypeModelFromJson(Map<String, dynamic> json) =>
    FarmTypeModel(
      id: json['id'] as int,
      name: json['name'] as String,
    );

Map<String, dynamic> _$FarmTypeModelToJson(FarmTypeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

MemberDataModel _$MemberDataModelFromJson(Map<String, dynamic> json) =>
    MemberDataModel(
      id: json['_id'] as String,
      nrcNo: json['nrc_no'] as String?,
      farmType: json['farm_type'] == null
          ? null
          : FarmTypeModel.fromJson(json['farm_type'] as Map<String, dynamic>),
      createdAt: json['created_at'] as String,
      memberId: json['member_id'] as String,
      mmName: json['mm_name'] as String,
      phoneNo: json['phone_no'] as String,
      profileImagePath: json['profile_img_path'] as String?,
      status: json['status'] as String,
      pointTotal: json['point_total'],
      position:
          PositionModel.fromJson(json['position'] as Map<String, dynamic>),
      profileUrl: json['profileUrl'] as String?,
    );

Map<String, dynamic> _$MemberDataModelToJson(MemberDataModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'member_id': instance.memberId,
      'mm_name': instance.mmName,
      'nrc_no': instance.nrcNo,
      'farm_type': instance.farmType,
      'phone_no': instance.phoneNo,
      'profile_img_path': instance.profileImagePath,
      'point_total': instance.pointTotal,
      'status': instance.status,
      'created_at': instance.createdAt,
      'position': instance.position,
      'profileUrl': instance.profileUrl,
    };

MemberListPayloadModel _$MemberListPayloadModelFromJson(
        Map<String, dynamic> json) =>
    MemberListPayloadModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => MemberDataModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: json['metadata'] == null
          ? null
          : MetadataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MemberListPayloadModelToJson(
        MemberListPayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

MembersListModel _$MembersListModelFromJson(Map<String, dynamic> json) =>
    MembersListModel(
      json['status'] as String?,
      json['status_code'] as int?,
      ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      json['payload'] == null
          ? null
          : MemberListPayloadModel.fromJson(
              json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MembersListModelToJson(MembersListModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.payload,
    };
