// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MemberProfile _$MemberProfileFromJson(Map<String, dynamic> json) =>
    MemberProfile(
      id: json['id'] as String?,
      memberId: json['memberId'] as String?,
      mmName: json['mmName'] as String?,
      phoneNo: json['phoneNo'] as String?,
      profileImgPath: json['profileImgPath'] as String?,
      status: json['status'] as String?,
      nrcNo: json['nrcNo'] as String?,
      creditPoints: json['creditPoints'] as int?,
      addressMmName: json['addressMmName'] as String?,
      addressEnName: json['addressEnName'] as String?,
    );

Map<String, dynamic> _$MemberProfileToJson(MemberProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'memberId': instance.memberId,
      'mmName': instance.mmName,
      'phoneNo': instance.phoneNo,
      'profileImgPath': instance.profileImgPath,
      'status': instance.status,
      'nrcNo': instance.nrcNo,
      'creditPoints': instance.creditPoints,
      'addressMmName': instance.addressMmName,
      'addressEnName': instance.addressEnName,
    };
