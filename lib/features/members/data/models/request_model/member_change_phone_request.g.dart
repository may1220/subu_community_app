// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_change_phone_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_MemberChangePhoneRequest _$$_MemberChangePhoneRequestFromJson(
        Map<String, dynamic> json) =>
    _$_MemberChangePhoneRequest(
      memberId: json['_id'] as String?,
      phoneNo: json['phone_no'] as String?,
      memberPin: json['old_pin'] as String?,
    );

Map<String, dynamic> _$$_MemberChangePhoneRequestToJson(
        _$_MemberChangePhoneRequest instance) =>
    <String, dynamic>{
      '_id': instance.memberId,
      'phone_no': instance.phoneNo,
      'old_pin': instance.memberPin,
    };
