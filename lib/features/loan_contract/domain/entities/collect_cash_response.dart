import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/domain/entities/errors.dart';
part 'collect_cash_response.g.dart';

@JsonSerializable()
class CollectCashResponse {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final Errors errors;
  CollectCashResponse(this.status, this.statusCode, this.errors);

  factory CollectCashResponse.fromJson(Map<String, dynamic> json) =>
      _$CollectCashResponseFromJson(json);
  Map<String, dynamic> toJson() => _$CollectCashResponseToJson(this);
}
