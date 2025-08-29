import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/app/data/models/metadata_model.dart';
part 'loan_contract_detail_model.g.dart';

@JsonSerializable()
class MemberModel {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: 'member_id')
  final String memberId;
  @JsonKey(name: 'mm_name')
  final String mmName;

  @JsonKey(name: 'status')
  final String? status;
  MemberModel(
    this.id,
    this.memberId,
    this.mmName,
    this.status,
  );
  factory MemberModel.fromJson(Map<String, dynamic> json) =>
      _$MemberModelFromJson(json);
  Map<String, dynamic> toJson() => _$MemberModelToJson(this);
}

@JsonSerializable()
class CountModel {
  @JsonKey(name: 'to transfer')
  final int? toTransferCount;
  @JsonKey(name: 'to collect')
  final int? toCollectCount;
  @JsonKey(name: 'paid')
  final int? paidCount;
  @JsonKey(name: 'lost')
  final int? lostCount;
  CountModel(this.toTransferCount, this.toCollectCount, this.paidCount,
      this.lostCount);
  factory CountModel.fromJson(Map<String, dynamic> json) =>
      _$CountModelFromJson(json);
  Map<String, dynamic> toJson() => _$CountModelToJson(this);
}

@JsonSerializable()
class DonorObjectModel {
  @JsonKey(name: 'amount')
  final int? amount;
  @JsonKey(name: 'donor_name')
  final String? donorName;
  @JsonKey(name: 'donor_id')
  final String? donorId;

  factory DonorObjectModel.fromJson(Map<String, dynamic> json) =>
      _$DonorObjectModelFromJson(json);

  DonorObjectModel({this.amount, this.donorId, this.donorName});

  Map<String, dynamic> toJson() => _$DonorObjectModelToJson(this);
}

@JsonSerializable()
class ContractDetailModel {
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
  final MemberModel? member;

  @JsonKey(name: 'created_at')
  final String? createdAt;
  ContractDetailModel(
      this.borrowedCreditPoint,
      this.usedCreditPoint,
      this.paybackCreditPoint,
      this.paybackCashAmount,
      this.paybackDate,
      this.status,
      this.id,
      this.member,
      this.createdAt);
  factory ContractDetailModel.fromJson(Map<String, dynamic> json) =>
      _$ContractDetailModelFromJson(json);
  Map<String, dynamic> toJson() => _$ContractDetailModelToJson(this);
}

@JsonSerializable()
class LoanContractDetailDataModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'ref_id')
  final String? refId;
  @JsonKey(name: 'lent_credit_point')
  final int? lentCreditPoint;
  @JsonKey(name: 'cash_collection_date')
  final String? cashCollectionDate;
  @JsonKey(name: 'contract_detail')
  final List<ContractDetailModel>? contractDetail;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'total_members')
  final int? totalMembers;
  @JsonKey(name: 'count')
  final CountModel? count;
  @JsonKey(name: 'lost_rate_percent')
  final double? lostRatePercent;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  LoanContractDetailDataModel(
      this.id,
      this.refId,
      this.lostRatePercent,
      this.lentCreditPoint,
      this.cashCollectionDate,
      this.contractDetail,
      this.status,
      this.totalMembers,
      this.count,
      this.createdAt);
  factory LoanContractDetailDataModel.fromJson(Map<String, dynamic> json) =>
      _$LoanContractDetailDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$LoanContractDetailDataModelToJson(this);
}

@JsonSerializable()
class LoanContractDetailPayloadModel {
  @JsonKey(name: 'data')
  final LoanContractDetailDataModel data;
  @JsonKey(name: 'metadata')
  final MetadataModel? metadata;

  LoanContractDetailPayloadModel({required this.data, required this.metadata});

  factory LoanContractDetailPayloadModel.fromJson(Map<String, dynamic> json) =>
      _$LoanContractDetailPayloadModelFromJson(json);
  Map<String, dynamic> toJson() => _$LoanContractDetailPayloadModelToJson(this);
}

@JsonSerializable()
class LoanContractDetailResponseModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel errors;
  @JsonKey(name: 'payload')
  final LoanContractDetailPayloadModel payload;
  LoanContractDetailResponseModel(
      this.status, this.statusCode, this.errors, this.payload);

  factory LoanContractDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoanContractDetailResponseModelFromJson(json);
  Map<String, dynamic> toJson() =>
      _$LoanContractDetailResponseModelToJson(this);
}
