import 'package:json_annotation/json_annotation.dart';
part 'list_request_model.g.dart';

@JsonSerializable()
class ListRequestModel {
  @JsonKey(name: 'page_size')
  final int? pageSize;

  @JsonKey(name: 'page_no')
  final int? pageNo;

  @JsonKey(name: 'search_term')
  final String? searchTerm;

  factory ListRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ListRequestModelFromJson(json);

  ListRequestModel({this.pageSize, this.pageNo, this.searchTerm});

  Map<String, dynamic> toJson() => _$ListRequestModelToJson(this);
}
