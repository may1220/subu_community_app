import 'package:json_annotation/json_annotation.dart';
part 'position_model.g.dart';

@JsonSerializable()
class PositionModel {
  @JsonKey(name: 'id')
  final int id;
  @JsonKey(name: 'en_name')
  final String enName;
  @JsonKey(name: 'mm_name')
  final String mmName;

  PositionModel({required this.id, required this.enName, required this.mmName});

  factory PositionModel.fromJson(Map<String, dynamic> json) =>
      _$PositionModelFromJson(json);

  Map<String, dynamic> toJson() => _$PositionModelToJson(this);
}
