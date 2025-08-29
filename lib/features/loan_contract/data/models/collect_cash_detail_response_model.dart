import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/app/data/models/metadata_model.dart';
part 'collect_cash_detail_response_model.g.dart';

@JsonSerializable()
class CollectCashDetailDataModel {
  @JsonKey(name: 'remaining_balance')
  final int? remainingBalance;
  @JsonKey(name: 'cash_to_collect')
  final int? cashToCollect;
  @JsonKey(name: 'lent_credit_point')
  final int? lentCreditPoint;

  CollectCashDetailDataModel(
      this.remainingBalance, this.cashToCollect, this.lentCreditPoint);

  factory CollectCashDetailDataModel.fromJson(Map<String, dynamic> json) =>
      _$CollectCashDetailDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$CollectCashDetailDataModelToJson(this);
}

@JsonSerializable()
class CollectCashDetailPayloadModel {
  @JsonKey(name: 'data')
  final CollectCashDetailDataModel data;
  @JsonKey(name: 'metadata')
  final MetadataModel? metadata;

  CollectCashDetailPayloadModel(this.data, this.metadata);

  factory CollectCashDetailPayloadModel.fromJson(Map<String, dynamic> json) =>
      _$CollectCashDetailPayloadModelFromJson(json);
  Map<String, dynamic> toJson() => _$CollectCashDetailPayloadModelToJson(this);
}

@JsonSerializable()
class CollectCashDetailResponseModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel errors;
  @JsonKey(name: 'payload')
  final CollectCashDetailPayloadModel payload;

  CollectCashDetailResponseModel(
      this.status, this.statusCode, this.errors, this.payload);

  factory CollectCashDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CollectCashDetailResponseModelFromJson(json);
  Map<String, dynamic> toJson() => _$CollectCashDetailResponseModelToJson(this);
}
