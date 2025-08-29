import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/app/data/models/metadata_model.dart';

part 'version_update_model.g.dart';

@JsonSerializable()
class DownloadLinkModel {
  @JsonKey(name: 'direct')
  final String? directLink;
  @JsonKey(name: 'store')
  final String? store;

  DownloadLinkModel({this.directLink, this.store});
  factory DownloadLinkModel.fromJson(Map<String, dynamic> json) =>
      _$DownloadLinkModelFromJson(json);
  Map<String, dynamic> toJson() => _$DownloadLinkModelToJson(this);
}

@JsonSerializable()
class AppDataModel {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: 'app_name')
  final String appName;
  @JsonKey(name: 'build_number')
  final int buildNumber;
  @JsonKey(name: 'download_link')
  final DownloadLinkModel? downloadLink;
  @JsonKey(name: 'is_force_update')
  final bool isForcedUpdate;
  @JsonKey(name: 'version_name')
  final String versionName;
  @JsonKey(name: 'change_log')
  final String? changeLog;

  AppDataModel({
    required this.id,
    required this.appName,
    required this.buildNumber,
    this.downloadLink,
    required this.isForcedUpdate,
    required this.versionName,
    this.changeLog,
  });
  factory AppDataModel.fromJson(Map<String, dynamic> json) =>
      _$AppDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$AppDataModelToJson(this);
}

@JsonSerializable()
class VersionUpdateDataModel {
  @JsonKey(name: 'ios')
  final AppDataModel? ios;
  @JsonKey(name: 'android')
  final AppDataModel? android;
  VersionUpdateDataModel({required this.ios, required this.android});
  factory VersionUpdateDataModel.fromJson(Map<String, dynamic> json) =>
      _$VersionUpdateDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$VersionUpdateDataModelToJson(this);
}

@JsonSerializable()
class VersionUpdatePayloadModel {
  @JsonKey(name: 'data')
  final VersionUpdateDataModel data;
  @JsonKey(name: 'metadata')
  final MetadataModel? metadata;

  VersionUpdatePayloadModel({required this.data, required this.metadata});

  factory VersionUpdatePayloadModel.fromJson(Map<String, dynamic> json) =>
      _$VersionUpdatePayloadModelFromJson(json);
  Map<String, dynamic> toJson() => _$VersionUpdatePayloadModelToJson(this);
}

@JsonSerializable()
class VersionUpdateModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel errors;
  @JsonKey(name: 'payload')
  final VersionUpdatePayloadModel payload;

  VersionUpdateModel(this.status, this.statusCode, this.errors, this.payload);

  factory VersionUpdateModel.fromJson(Map<String, dynamic> json) =>
      _$VersionUpdateModelFromJson(json);
  Map<String, dynamic> toJson() => _$VersionUpdateModelToJson(this);
}
