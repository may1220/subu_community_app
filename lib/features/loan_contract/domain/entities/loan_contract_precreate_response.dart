import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/domain/entities/metadata.dart';
part 'loan_contract_precreate_response.g.dart';

@JsonSerializable()
class LoanContractPrecreateMemberData {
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

  LoanContractPrecreateMemberData({
    required this.id,
    required this.memberId,
    this.mmName,
    this.loanAmount,
    this.status,
  });

  factory LoanContractPrecreateMemberData.fromJson(Map<String, dynamic> json) =>
      _$LoanContractPrecreateMemberDataFromJson(json);
  Map<String, dynamic> toJson() =>
      _$LoanContractPrecreateMemberDataToJson(this);
}

@JsonSerializable()
class LoanContractPrecreateData {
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
  final List<LoanContractPrecreateMemberData>? members;

  LoanContractPrecreateData({
    this.status,
    this.message,
    this.memberCount,
    this.totalPoints,
    this.pointsEachMember,
    this.contractDate,
    this.paybackDate,
    this.members,
  });

  factory LoanContractPrecreateData.fromJson(Map<String, dynamic> json) =>
      _$LoanContractPrecreateDataFromJson(json);
  Map<String, dynamic> toJson() => _$LoanContractPrecreateDataToJson(this);
}

@JsonSerializable()
class LoanContractPrecreatePayload {
  @JsonKey(name: 'data')
  final LoanContractPrecreateData data;
  @JsonKey(name: 'metadata')
  final Metadata? metadata;

  LoanContractPrecreatePayload({required this.data, required this.metadata});

  factory LoanContractPrecreatePayload.fromJson(Map<String, dynamic> json) =>
      _$LoanContractPrecreatePayloadFromJson(json);
  Map<String, dynamic> toJson() => _$LoanContractPrecreatePayloadToJson(this);
}

@JsonSerializable()
class LoanContractPrecreateResponse {
  @JsonKey(name: 'payload')
  final LoanContractPrecreatePayload payload;
  LoanContractPrecreateResponse(this.payload);

  factory LoanContractPrecreateResponse.fromJson(Map<String, dynamic> json) =>
      _$LoanContractPrecreateResponseFromJson(json);
  Map<String, dynamic> toJson() => _$LoanContractPrecreateResponseToJson(this);
}
