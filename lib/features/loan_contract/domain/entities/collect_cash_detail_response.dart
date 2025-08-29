import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
part 'collect_cash_detail_response.g.dart';

@JsonSerializable()
class CollectCashDetailResponse {
  @JsonKey(name: 'remaining_balance')
  final int? remainingBalance;
  @JsonKey(name: 'cash_to_collect')
  final int? cashToCollect;
  @JsonKey(name: 'lent_credit_point')
  final int? lentCreditPoint;

  factory CollectCashDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$CollectCashDetailResponseFromJson(json);

  CollectCashDetailResponse(
      {this.remainingBalance, this.cashToCollect, this.lentCreditPoint});
  Map<String, dynamic> toJson() => _$CollectCashDetailResponseToJson(this);
}
