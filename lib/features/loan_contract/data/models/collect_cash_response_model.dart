import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';

part 'collect_cash_response_model.g.dart';

@JsonSerializable()
class CollectCashResponseModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel errors;
  CollectCashResponseModel(this.status, this.statusCode, this.errors);

  factory CollectCashResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CollectCashResponseModelFromJson(json);
  Map<String, dynamic> toJson() => _$CollectCashResponseModelToJson(this);
}
