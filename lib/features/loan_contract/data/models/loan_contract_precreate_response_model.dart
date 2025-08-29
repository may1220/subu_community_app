import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/app/data/models/metadata_model.dart';
part 'loan_contract_precreate_response_model.g.dart';

@JsonSerializable()
class LoanContractPrecreateMemberDataModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'member_id')
  final String? memberId;
  @JsonKey(name: 'mm_name')
  final String? mmName;
  @JsonKey(name: 'loan_amount')
  final int? loanAmount;
  @JsonKey(name: 'status')
  final String? status;

  LoanContractPrecreateMemberDataModel({
    required this.id,
    required this.memberId,
    this.mmName,
    this.loanAmount,
    this.status,
  });

  factory LoanContractPrecreateMemberDataModel.fromJson(
          Map<String, dynamic> json) =>
      _$LoanContractPrecreateMemberDataModelFromJson(json);
  Map<String, dynamic> toJson() =>
      _$LoanContractPrecreateMemberDataModelToJson(this);
}

@JsonSerializable()
class LoanContractPrecreateDataModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'message')
  final String? message;
  @JsonKey(name: 'member_count')
  final int? memberCount;
  @JsonKey(name: 'total_points')
  final int? totalPoints;
  @JsonKey(name: 'points_each_member')
  final int? pointsEachMember;
  @JsonKey(name: 'contract_date')
  final String? contractDate;
  @JsonKey(name: 'payback_date')
  final String? paybackDate;
  @JsonKey(name: 'members')
  final List<LoanContractPrecreateMemberDataModel>? members;

  LoanContractPrecreateDataModel({
    this.status,
    this.message,
    this.memberCount,
    this.totalPoints,
    this.pointsEachMember,
    this.contractDate,
    this.paybackDate,
    this.members,
  });

  factory LoanContractPrecreateDataModel.fromJson(Map<String, dynamic> json) =>
      _$LoanContractPrecreateDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$LoanContractPrecreateDataModelToJson(this);
}

@JsonSerializable()
class LoanContractPrecreatePayloadModel {
  @JsonKey(name: 'data')
  final LoanContractPrecreateDataModel data;
  @JsonKey(name: 'metadata')
  final MetadataModel? metadata;

  LoanContractPrecreatePayloadModel(
      {required this.data, required this.metadata});

  factory LoanContractPrecreatePayloadModel.fromJson(
          Map<String, dynamic> json) =>
      _$LoanContractPrecreatePayloadModelFromJson(json);
  Map<String, dynamic> toJson() =>
      _$LoanContractPrecreatePayloadModelToJson(this);
}

@JsonSerializable()
class LoanContractPrecreateResponseModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel errors;
  @JsonKey(name: 'payload')
  final LoanContractPrecreatePayloadModel payload;
  LoanContractPrecreateResponseModel(
      this.status, this.statusCode, this.errors, this.payload);

  factory LoanContractPrecreateResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$LoanContractPrecreateResponseModelFromJson(json);
  Map<String, dynamic> toJson() =>
      _$LoanContractPrecreateResponseModelToJson(this);
}
