// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'version_update.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VersionUpdate _$VersionUpdateFromJson(Map<String, dynamic> json) =>
    VersionUpdate(
      directLink: json['directLink'] as String?,
      storeLink: json['storeLink'] as String?,
      showDialog: json['showDialog'] as bool,
      buildNumber: json['buildNumber'] as int,
      appName: json['appName'] as String,
      isForcedUpdate: json['isForcedUpdate'] as bool,
      versionName: json['versionName'] as String,
      changeLog: json['changeLog'] as String?,
    );

Map<String, dynamic> _$VersionUpdateToJson(VersionUpdate instance) =>
    <String, dynamic>{
      'buildNumber': instance.buildNumber,
      'appName': instance.appName,
      'directLink': instance.directLink,
      'storeLink': instance.storeLink,
      'isForcedUpdate': instance.isForcedUpdate,
      'versionName': instance.versionName,
      'showDialog': instance.showDialog,
      'changeLog': instance.changeLog,
    };
