import 'package:freezed_annotation/freezed_annotation.dart';

part 'loan_contract_detail_request_model.freezed.dart';
part 'loan_contract_detail_request_model.g.dart';

@freezed
class LoanContractDetailRequestModel with _$LoanContractDetailRequestModel {
  factory LoanContractDetailRequestModel({
    required String loanId,
    String? filter,
  }) = _LoanContractDetailRequestModel;

  factory LoanContractDetailRequestModel.fromJson(Map<String, dynamic> json) =>
      _$LoanContractDetailRequestModelFromJson(json);
}
