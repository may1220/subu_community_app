import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/app/data/models/metadata_model.dart';

part 'loan_contract_list_model.g.dart';

@JsonSerializable()
class LoanContractModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'loan_id')
  final String? loanId;
  @JsonKey(name: 'committee_id')
  final String? committeeId;
  @JsonKey(name: 'contract_date')
  final String? contractDate;
  @JsonKey(name: 'pay_back_date')
  final String? payBackDate;
  @JsonKey(name: 'total_members')
  final int? memberCount;
  @JsonKey(name: 'is_closed')
  final bool? isClosed;
  @JsonKey(name: 'lent_credit_point')
  final int? lentCreditPoint;
  @JsonKey(name: 'lost_rate')
  final double? lostRate;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'created_by')
  final String? createdBy;
  LoanContractModel(
      this.id,
      this.loanId,
      this.committeeId,
      this.contractDate,
      this.payBackDate,
      this.isClosed,
      this.memberCount,
      this.lentCreditPoint,
      this.lostRate,
      this.status,
      this.createdBy);
  factory LoanContractModel.fromJson(Map<String, dynamic> json) =>
      _$LoanContractModelFromJson(json);
  Map<String, dynamic> toJson() => _$LoanContractModelToJson(this);
}

@JsonSerializable()
class LoanContractListPayloadModel {
  @JsonKey(name: 'data')
  final List<LoanContractModel> data;
  @JsonKey(name: 'metadata')
  final MetadataModel? metadata;

  LoanContractListPayloadModel({required this.data, required this.metadata});

  factory LoanContractListPayloadModel.fromJson(Map<String, dynamic> json) =>
      _$LoanContractListPayloadModelFromJson(json);
  Map<String, dynamic> toJson() => _$LoanContractListPayloadModelToJson(this);
}

@JsonSerializable()
class LoanContractListResponseModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel errors;
  @JsonKey(name: 'payload')
  final LoanContractListPayloadModel payload;
  LoanContractListResponseModel(
      this.status, this.statusCode, this.errors, this.payload);

  factory LoanContractListResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoanContractListResponseModelFromJson(json);
  Map<String, dynamic> toJson() => _$LoanContractListResponseModelToJson(this);
}
