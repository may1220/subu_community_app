import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/domain/entities/errors.dart';
part 'transfer_credit_point_response.g.dart';

@JsonSerializable()
class TransferCreditPointResponse {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final Errors errors;
  TransferCreditPointResponse(this.status, this.statusCode, this.errors);

  factory TransferCreditPointResponse.fromJson(Map<String, dynamic> json) =>
      _$TransferCreditPointResponseFromJson(json);
  Map<String, dynamic> toJson() => _$TransferCreditPointResponseToJson(this);
}
