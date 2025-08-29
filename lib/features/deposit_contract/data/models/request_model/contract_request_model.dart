import 'package:freezed_annotation/freezed_annotation.dart';

part 'contract_request_model.freezed.dart';
part 'contract_request_model.g.dart';

@freezed
class ContractRequestModel with _$ContractRequestModel {
  factory ContractRequestModel({
    @JsonKey(name: 'page_size') int? pageSize,
    @JsonKey(name: 'page_no') int? pageNo,
  }) = _ContractRequestModel;

  factory ContractRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ContractRequestModelFromJson(json);
}
