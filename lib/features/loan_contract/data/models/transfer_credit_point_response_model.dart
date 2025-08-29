import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';

part 'transfer_credit_point_response_model.g.dart';

@JsonSerializable()
class TransferCreditPointResponseModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel errors;
  TransferCreditPointResponseModel(this.status, this.statusCode, this.errors);

  factory TransferCreditPointResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$TransferCreditPointResponseModelFromJson(json);
  Map<String, dynamic> toJson() =>
      _$TransferCreditPointResponseModelToJson(this);
}
