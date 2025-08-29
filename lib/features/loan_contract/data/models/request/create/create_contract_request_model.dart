import 'package:freezed_annotation/freezed_annotation.dart';
part 'create_contract_request_model.freezed.dart';
part 'create_contract_request_model.g.dart';

@freezed
class CreateContractRequestModel with _$CreateContractRequestModel {
  factory CreateContractRequestModel({
    @JsonKey(name: 'payback_date') required String payBackDate,
    @JsonKey(name: 'confirm_pin') required String confirmPin,
    @JsonKey(name: 'ott') String? ott,
  }) = _CreateContractRequestModel;

  factory CreateContractRequestModel.fromJson(Map<String, dynamic> json) =>
      _$CreateContractRequestModelFromJson(json);
}
