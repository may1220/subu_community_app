import 'package:json_annotation/json_annotation.dart';

part 'errors_model.g.dart';

@JsonSerializable()
class ErrorsModel {
  @JsonKey(name: 'messaege')
  final String? message;

  ErrorsModel({required this.message});

  factory ErrorsModel.fromJson(Map<String, dynamic> json) =>
      _$ErrorsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorsModelToJson(this);
}
