import 'package:json_annotation/json_annotation.dart';

part 'notification_list_request_model.g.dart';

@JsonSerializable()
class NotiListRequestModel {
  @JsonKey(name: 'page_size')
  final int? pageSize;
  @JsonKey(name: 'page_no')
  final int? pageNo;
  factory NotiListRequestModel.fromJson(Map<String, dynamic> json) =>
      _$NotiListRequestModelFromJson(json);

  NotiListRequestModel({this.pageSize, this.pageNo});

  Map<String, dynamic> toJson() => _$NotiListRequestModelToJson(this);
}
