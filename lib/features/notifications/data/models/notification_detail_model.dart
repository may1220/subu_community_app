import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/notifications/data/models/notification_list_model.dart';

part 'notification_detail_model.g.dart';

@JsonSerializable()
class NotiDetailPayloadModel {
  @JsonKey(name: 'data')
  final NotiModel data;

  factory NotiDetailPayloadModel.fromJson(Map<String, dynamic> json) =>
      _$NotiDetailPayloadModelFromJson(json);

  NotiDetailPayloadModel(this.data);

  Map<String, dynamic> toJson() => _$NotiDetailPayloadModelToJson(this);
}

@JsonSerializable()
class NotiDetailModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel errors;
  @JsonKey(name: 'payload')
  final NotiDetailPayloadModel notiPayload;
  NotiDetailModel(this.status, this.statusCode, this.errors, this.notiPayload);

  factory NotiDetailModel.fromJson(Map<String, dynamic> json) =>
      _$NotiDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotiDetailModelToJson(this);
}
