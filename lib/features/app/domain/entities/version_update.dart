import 'package:json_annotation/json_annotation.dart';

part 'version_update.g.dart';

@JsonSerializable()
class VersionUpdate {
  final int buildNumber;
  final String appName;
  final String? directLink;
  final String? storeLink;
  final bool isForcedUpdate;
  final String versionName;
  final bool showDialog;
  final String? changeLog;

  VersionUpdate(
      {this.directLink,
      this.storeLink,
      required this.showDialog,
      required this.buildNumber,
      required this.appName,
      required this.isForcedUpdate,
      required this.versionName,
      required this.changeLog});
  factory VersionUpdate.fromJson(Map<String, dynamic> json) =>
      _$VersionUpdateFromJson(json);
  Map<String, dynamic> toJson() => _$VersionUpdateToJson(this);
}
