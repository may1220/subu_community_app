import 'package:freezed_annotation/freezed_annotation.dart';

part 'collect_cash_request_model.freezed.dart';
part 'collect_cash_request_model.g.dart';

@freezed
class CollectCashParam with _$CollectCashParam {
  factory CollectCashParam({
    @JsonKey(name: 'loan_id') required String loanId,
    @JsonKey(name: 'loan_detail_id') required String loanDetailId,
  }) = _CollectCashParam;

  factory CollectCashParam.fromJson(Map<String, dynamic> json) =>
      _$CollectCashParamFromJson(json);
}

@freezed
class CollectCashRequestModel with _$CollectCashRequestModel {
  factory CollectCashRequestModel({
    @JsonKey(name: 'chairman_pin') required String confirmPin,
    @JsonKey(name: 'ott') String? ott,
  }) = _CollectCashRequestModel;

  factory CollectCashRequestModel.fromJson(Map<String, dynamic> json) =>
      _$CollectCashRequestModelFromJson(json);
}
