import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
part 'create_loan_contract_model.g.dart';

@JsonSerializable()
class CreateLoanContractResponseModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel errors;
  CreateLoanContractResponseModel(this.status, this.statusCode, this.errors);

  factory CreateLoanContractResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CreateLoanContractResponseModelFromJson(json);
  Map<String, dynamic> toJson() =>
      _$CreateLoanContractResponseModelToJson(this);
}
