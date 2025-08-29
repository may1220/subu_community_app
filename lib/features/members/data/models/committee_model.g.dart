// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'committee_model.dart';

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
      deviceId: json['device_id'] as String?,
      lostRatePercent: (json['lost_rate_percent'] as num?)?.toDouble(),
      isFirstLogin: json['is_first_login'] as bool?,
      isActive: json['is_active'] as bool?,
      officeId: json['office_id'] as String?,
      regionId: json['region_id'] as String?,
      townShipId: json['township_id'] as String?,
      villageTractId: json['village_tract_id'] as String?,
    );

Map<String, dynamic> _$CommitteeModelToJson(CommitteeModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'code': instance.code,
      'username': instance.userName,
      'mm_village_name': instance.mmVillageName,
      'en_village_name': instance.enVillageName,
      'device_id': instance.deviceId,
      'lost_rate_percent': instance.lostRatePercent,
      'is_first_login': instance.isFirstLogin,
      'is_active': instance.isActive,
      'office_id': instance.officeId,
      'region_id': instance.regionId,
      'township_id': instance.townShipId,
      'village_tract_id': instance.villageTractId,
    };

AmountObject _$AmountObjectFromJson(Map<String, dynamic> json) => AmountObject(
      total: json['total'] as int?,
    );

Map<String, dynamic> _$AmountObjectToJson(AmountObject instance) =>
    <String, dynamic>{
      'total': instance.total,
    };
