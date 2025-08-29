// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'version_update_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DownloadLinkModel _$DownloadLinkModelFromJson(Map<String, dynamic> json) =>
    DownloadLinkModel(
      directLink: json['direct'] as String?,
      store: json['store'] as String?,
    );

Map<String, dynamic> _$DownloadLinkModelToJson(DownloadLinkModel instance) =>
    <String, dynamic>{
      'direct': instance.directLink,
      'store': instance.store,
    };

AppDataModel _$AppDataModelFromJson(Map<String, dynamic> json) => AppDataModel(
      id: json['_id'] as String,
      appName: json['app_name'] as String,
      buildNumber: json['build_number'] as int,
      downloadLink: json['download_link'] == null
          ? null
          : DownloadLinkModel.fromJson(
              json['download_link'] as Map<String, dynamic>),
      isForcedUpdate: json['is_force_update'] as bool,
      versionName: json['version_name'] as String,
      changeLog: json['change_log'] as String?,
    );

Map<String, dynamic> _$AppDataModelToJson(AppDataModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'app_name': instance.appName,
      'build_number': instance.buildNumber,
      'download_link': instance.downloadLink,
      'is_force_update': instance.isForcedUpdate,
      'version_name': instance.versionName,
      'change_log': instance.changeLog,
    };

VersionUpdateDataModel _$VersionUpdateDataModelFromJson(
        Map<String, dynamic> json) =>
    VersionUpdateDataModel(
      ios: json['ios'] == null
          ? null
          : AppDataModel.fromJson(json['ios'] as Map<String, dynamic>),
      android: json['android'] == null
          ? null
          : AppDataModel.fromJson(json['android'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VersionUpdateDataModelToJson(
        VersionUpdateDataModel instance) =>
    <String, dynamic>{
      'ios': instance.ios,
      'android': instance.android,
    };

VersionUpdatePayloadModel _$VersionUpdatePayloadModelFromJson(
        Map<String, dynamic> json) =>
    VersionUpdatePayloadModel(
      data:
          VersionUpdateDataModel.fromJson(json['data'] as Map<String, dynamic>),
      metadata: json['metadata'] == null
          ? null
          : MetadataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VersionUpdatePayloadModelToJson(
        VersionUpdatePayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

VersionUpdateModel _$VersionUpdateModelFromJson(Map<String, dynamic> json) =>
    VersionUpdateModel(
      json['status'] as String?,
      json['status_code'] as int?,
      ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      VersionUpdatePayloadModel.fromJson(
          json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$VersionUpdateModelToJson(VersionUpdateModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.payload,
    };
