import 'package:json_annotation/json_annotation.dart';
part 'transaction_request_model.g.dart';

@JsonSerializable()
class TransactionListRequestModel {
  @JsonKey(name: 'page_size')
  final int? pageSize;

  @JsonKey(name: 'page_no')
  final int? pageNo;
  @JsonKey(name: 'year')
  final int? year;

  factory TransactionListRequestModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionListRequestModelFromJson(json);

  TransactionListRequestModel({this.pageSize, this.pageNo, this.year});

  Map<String, dynamic> toJson() => _$TransactionListRequestModelToJson(this);
}
