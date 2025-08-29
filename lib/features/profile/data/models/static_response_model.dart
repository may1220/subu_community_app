import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/app/data/models/metadata_model.dart';
part 'static_response_model.g.dart';

@JsonSerializable()
class StaticPageDataModel {
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'content')
  final String? content;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  factory StaticPageDataModel.fromJson(Map<String, dynamic> json) =>
      _$StaticPageDataModelFromJson(json);

  StaticPageDataModel({this.name, this.content, this.updatedAt});
  Map<String, dynamic> toJson() => _$StaticPageDataModelToJson(this);
}

@JsonSerializable()
class StaticPagePayloadModel {
  @JsonKey(name: 'data')
  final StaticPageDataModel? data;
  @JsonKey(name: 'metadata')
  final MetadataModel? metadata;

  StaticPagePayloadModel({
    this.data,
    this.metadata,
  });
  factory StaticPagePayloadModel.fromJson(Map<String, dynamic> json) =>
      _$StaticPagePayloadModelFromJson(json);
  Map<String, dynamic> toJson() => _$StaticPagePayloadModelToJson(this);
}

@JsonSerializable()
class StaticPageResponseModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'error')
  final ErrorsModel? error;
  @JsonKey(name: 'payload')
  final StaticPagePayloadModel? payload;

  StaticPageResponseModel(
      {this.status, this.statusCode, this.error, this.payload});
  factory StaticPageResponseModel.fromJson(Map<String, dynamic> json) =>
      _$StaticPageResponseModelFromJson(json);
  Map<String, dynamic> toJson() => _$StaticPageResponseModelToJson(this);
}
