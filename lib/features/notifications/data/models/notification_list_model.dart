import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/app/data/models/metadata_model.dart';

part 'notification_list_model.g.dart';

@JsonSerializable()
class TemplateModel {
  @JsonKey(name: 'title')
  final String? title;
  @JsonKey(name: 'body')
  final String? body;
  factory TemplateModel.fromJson(Map<String, dynamic> json) =>
      _$TemplateModelFromJson(json);

  TemplateModel({this.title, this.body});

  Map<String, dynamic> toJson() => _$TemplateModelToJson(this);
}

@JsonSerializable()
class NotiModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'receiver_id')
  final String? receiverId;
  @JsonKey(name: 'type')
  final String? type;
  @JsonKey(name: 'send_by')
  final String? sendBy;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'is_read')
  final bool? isRead;
  @JsonKey(name: 'template')
  final TemplateModel? template;
  factory NotiModel.fromJson(Map<String, dynamic> json) =>
      _$NotiModelFromJson(json);

  NotiModel(
      {this.id,
      this.receiverId,
      this.type,
      this.sendBy,
      this.isRead,
      this.updatedAt,
      this.template});

  Map<String, dynamic> toJson() => _$NotiModelToJson(this);
}

@JsonSerializable()
class NotiPayloadModel {
  @JsonKey(name: 'data')
  final List<NotiModel> data;
  @JsonKey(name: 'metadata')
  final MetadataModel? metadata;

  factory NotiPayloadModel.fromJson(Map<String, dynamic> json) =>
      _$NotiPayloadModelFromJson(json);

  NotiPayloadModel(this.data, this.metadata);

  Map<String, dynamic> toJson() => _$NotiPayloadModelToJson(this);
}

@JsonSerializable()
class NotiListModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel errors;
  @JsonKey(name: 'payload')
  final NotiPayloadModel notiPayload;
  NotiListModel(this.status, this.statusCode, this.errors, this.notiPayload);

  factory NotiListModel.fromJson(Map<String, dynamic> json) =>
      _$NotiListModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotiListModelToJson(this);
}
