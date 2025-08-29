import 'package:freezed_annotation/freezed_annotation.dart';

part 'metadata.g.dart';

@JsonSerializable()
class Metadata {
  @JsonKey(name: 'total_items')
  final int? totalItems;

  @JsonKey(name: 'total_pages')
  final int? totalPages;

  @JsonKey(name: 'current_page')
  final int? currentPage;

  Metadata(
      {required this.totalItems,
      required this.totalPages,
      required this.currentPage});
  factory Metadata.fromJson(Map<String, dynamic> json) =>
      _$MetadataFromJson(json);

  Map<String, dynamic> toJson() => _$MetadataToJson(this);
}
