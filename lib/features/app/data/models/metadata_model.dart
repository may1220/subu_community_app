import 'package:freezed_annotation/freezed_annotation.dart';

part 'metadata_model.g.dart';

@JsonSerializable()
class MetadataModel {
  @JsonKey(name: 'total_items')
  final int? totalItems;

  @JsonKey(name: 'total_pages')
  final int? totalPages;

  @JsonKey(name: 'current_page')
  final int? currentPage;

  MetadataModel(
      {required this.totalItems,
      required this.totalPages,
      required this.currentPage});
  factory MetadataModel.fromJson(Map<String, dynamic> json) =>
      _$MetadataModelFromJson(json);

  Map<String, dynamic> toJson() => _$MetadataModelToJson(this);
}
