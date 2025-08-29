// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FarmType _$FarmTypeFromJson(Map<String, dynamic> json) => FarmType(
      json['id'] as int?,
      json['name'] as String?,
    );

Map<String, dynamic> _$FarmTypeToJson(FarmType instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

Position _$PositionFromJson(Map<String, dynamic> json) => Position(
      id: json['id'] as int,
      enName: json['enName'] as String,
      mmName: json['mmName'] as String,
    );

Map<String, dynamic> _$PositionToJson(Position instance) => <String, dynamic>{
      'id': instance.id,
      'enName': instance.enName,
      'mmName': instance.mmName,
    };

MemberData _$MemberDataFromJson(Map<String, dynamic> json) => MemberData(
      id: json['id'] as String,
      nrcNo: json['nrcNo'] as String?,
      farmType: json['farmType'] == null
          ? null
          : FarmType.fromJson(json['farmType'] as Map<String, dynamic>),
      createdAt: json['createdAt'] as String,
      memberId: json['memberId'] as String,
      mmName: json['mmName'] as String,
      phoneNo: json['phoneNo'] as String,
      profileImagePath: json['profileImagePath'] as String?,
      status: json['status'] as String,
      coinAmount: json['coinAmount'] as int?,
      position: json['position'] == null
          ? null
          : Position.fromJson(json['position'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MemberDataToJson(MemberData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'memberId': instance.memberId,
      'mmName': instance.mmName,
      'nrcNo': instance.nrcNo,
      'farmType': instance.farmType,
      'phoneNo': instance.phoneNo,
      'profileImagePath': instance.profileImagePath,
      'coinAmount': instance.coinAmount,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'position': instance.position,
    };

MemberListPayload _$MemberListPayloadFromJson(Map<String, dynamic> json) =>
    MemberListPayload(
      data: (json['data'] as List<dynamic>)
          .map((e) => MemberData.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: json['metadata'] == null
          ? null
          : Metadata.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MemberListPayloadToJson(MemberListPayload instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

MembersList _$MembersListFromJson(Map<String, dynamic> json) => MembersList(
      json['status'] as String?,
      json['statusCode'] as int?,
      Errors.fromJson(json['errors'] as Map<String, dynamic>),
      json['payload'] == null
          ? null
          : MemberListPayload.fromJson(json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MembersListToJson(MembersList instance) =>
    <String, dynamic>{
      'status': instance.status,
      'statusCode': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.payload,
    };
