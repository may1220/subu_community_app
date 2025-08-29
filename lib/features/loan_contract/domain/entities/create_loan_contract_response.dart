import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/app/domain/entities/errors.dart';
part 'create_loan_contract_response.g.dart';

@JsonSerializable()
class CreateLoanContractResponse {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final Errors errors;
  CreateLoanContractResponse(this.status, this.statusCode, this.errors);

  factory CreateLoanContractResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateLoanContractResponseFromJson(json);
  Map<String, dynamic> toJson() => _$CreateLoanContractResponseToJson(this);
}
