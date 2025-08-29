import 'package:freezed_annotation/freezed_annotation.dart';

part 'transfer_request_model.freezed.dart';
part 'transfer_request_model.g.dart';

@freezed
class TransferCreditRequestModel with _$TransferCreditRequestModel {
  factory TransferCreditRequestModel({
    @JsonKey(name: 'loan_id') required String loanId,
    @JsonKey(name: 'member_id') String? memberId,
    @JsonKey(name: 'ott') String? ott,
    @JsonKey(name: 'confirm_pin') required String confirmPin,
  }) = _TransferCreditRequestModel;

  factory TransferCreditRequestModel.fromJson(Map<String, dynamic> json) =>
      _$TransferCreditRequestModelFromJson(json);
}
