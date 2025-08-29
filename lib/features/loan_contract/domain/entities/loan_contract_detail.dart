import 'package:json_annotation/json_annotation.dart';

part 'loan_contract_detail.g.dart';

@JsonSerializable()
class Member {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: 'member_id')
  final String memberId;
  @JsonKey(name: 'mm_name')
  final String mmMemberName;
  Member({
    required this.id,
    required this.memberId,
    required this.mmMemberName,
  });
  factory Member.fromJson(Map<String, dynamic> json) => _$MemberFromJson(json);
  Map<String, dynamic> toJson() => _$MemberToJson(this);
}

@JsonSerializable()
class Count {
  @JsonKey(name: 'to transfer')
  final int? toTransferCount;
  @JsonKey(name: 'to collect')
  final int? toCollectCount;
  @JsonKey(name: 'paid')
  final int? paidCount;
  @JsonKey(name: 'lost')
  final int? lostCount;
  Count(
      {this.toTransferCount,
      this.toCollectCount,
      this.paidCount,
      this.lostCount});
  factory Count.fromJson(Map<String, dynamic> json) => _$CountFromJson(json);
  Map<String, dynamic> toJson() => _$CountToJson(this);
}

@JsonSerializable()
class ContractDetail {
  @JsonKey(name: 'borrowed_credit_point')
  final int? borrowedCreditPoint;
  @JsonKey(name: 'used_credit_point')
  final int? usedCreditPoint;
  @JsonKey(name: 'payback_credit_point')
  final int? paybackCreditPoint;
  @JsonKey(name: 'payback_cash_amount')
  final int? paybackCashAmount;
  @JsonKey(name: 'payback_date')
  final String? paybackDate;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'member')
  final Member? member;

  ContractDetail({
    this.borrowedCreditPoint,
    this.usedCreditPoint,
    this.paybackCreditPoint,
    this.paybackCashAmount,
    this.paybackDate,
    this.status,
    this.id,
    this.member,
  });
  factory ContractDetail.fromJson(Map<String, dynamic> json) =>
      _$ContractDetailFromJson(json);
  Map<String, dynamic> toJson() => _$ContractDetailToJson(this);
}

@JsonSerializable()
class LoanContractDetailResponse {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'ref_id')
  final String? refId;
  @JsonKey(name: 'lent_credit_point')
  final int? lentCreditPoint;
  @JsonKey(name: 'cash_collection_date')
  final String? cashCollectionDate;
  @JsonKey(name: 'contract_detail')
  final List<ContractDetail>? contractDetail;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'total_members')
  final int? totalMembers;
  @JsonKey(name: 'count')
  final Count? count;
  @JsonKey(name: 'lost_rate_percent')
  final double? lostRatePercent;

  @JsonKey(name: 'created_at')
  final String? createdAt;
  LoanContractDetailResponse(
      {this.id,
      this.refId,
      this.lentCreditPoint,
      this.cashCollectionDate,
      this.contractDetail,
      this.status,
      this.lostRatePercent,
      this.totalMembers,
      this.count,
      this.createdAt});
  factory LoanContractDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$LoanContractDetailResponseFromJson(json);
  Map<String, dynamic> toJson() => _$LoanContractDetailResponseToJson(this);
}

// @JsonSerializable()
// class LoanContractDetailPayload {
//   @JsonKey(name: 'data')
//   final LoanContractDetailData data;

//   LoanContractDetailPayload({required this.data});

//   factory LoanContractDetailPayload.fromJson(Map<String, dynamic> json) =>
//       _$LoanContractDetailPayloadFromJson(json);
//   Map<String, dynamic> toJson() => _$LoanContractDetailPayloadToJson(this);
// }

// @JsonSerializable()
// class LoanContractDetailResponse {
//   @JsonKey(name: 'payload')
//   final LoanContractDetailPayload payload;
//   LoanContractDetailResponse({required this.payload});

//   factory LoanContractDetailResponse.fromJson(Map<String, dynamic> json) =>
//       _$LoanContractDetailResponseFromJson(json);
//   Map<String, dynamic> toJson() => _$LoanContractDetailResponseToJson(this);
// }
