import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/app/data/models/metadata_model.dart';
import 'package:vshop/features/app/domain/entities/metadata.dart';
part 'dashboard_model.g.dart';

@JsonSerializable()
class ActiveLoanContractModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'cash_collection_date')
  final String? cashCollectionDate;
  factory ActiveLoanContractModel.fromJson(Map<String, dynamic> json) =>
      _$ActiveLoanContractModelFromJson(json);

  ActiveLoanContractModel({this.id, this.cashCollectionDate});

  Map<String, dynamic> toJson() => _$ActiveLoanContractModelToJson(this);
}

@JsonSerializable()
class LastDepositModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'next_deposit_date')
  final String? nextDepositDate;
  factory LastDepositModel.fromJson(Map<String, dynamic> json) =>
      _$LastDepositModelFromJson(json);

  LastDepositModel(this.id, this.nextDepositDate);

  Map<String, dynamic> toJson() => _$LastDepositModelToJson(this);
}

@JsonSerializable()
class DashboardLoanModel {
  @JsonKey(name: 'lostRatePercent')
  final double? lostRatePercent;
  @JsonKey(name: 'activeLoanContract')
  final ActiveLoanContractModel? activeLoanContract;
  factory DashboardLoanModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardLoanModelFromJson(json);

  DashboardLoanModel({this.lostRatePercent, this.activeLoanContract});

  Map<String, dynamic> toJson() => _$DashboardLoanModelToJson(this);
}

@JsonSerializable()
class DashboardDepositModel {
  @JsonKey(name: 'depositCount')
  final int? depositCount;
  @JsonKey(name: 'lastDeposit')
  final LastDepositModel? lastDeposit;
  factory DashboardDepositModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardDepositModelFromJson(json);

  DashboardDepositModel({this.depositCount, this.lastDeposit});

  Map<String, dynamic> toJson() => _$DashboardDepositModelToJson(this);
}

@JsonSerializable()
class DashboardMemberModel {
  @JsonKey(name: 'total')
  final int? total;
  @JsonKey(name: 'active')
  final int? active;
  @JsonKey(name: 'inactive')
  final int? inactive;
  @JsonKey(name: 'unverified')
  final int? unverified;
  @JsonKey(name: 'male')
  final int? male;
  @JsonKey(name: 'female')
  final int? female;
  factory DashboardMemberModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardMemberModelFromJson(json);

  DashboardMemberModel(
      {this.total,
      this.active,
      this.inactive,
      this.unverified,
      this.male,
      this.female});

  Map<String, dynamic> toJson() => _$DashboardMemberModelToJson(this);
}

@JsonSerializable()
class DashboardFinanceModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'point_amount')
  final List<DonorObjectModel>? pointAmount;
  @JsonKey(name: 'cash_amount')
  final List<DonorObjectModel>? cashAmount;
  @JsonKey(name: 'funded_amount')
  final List<DonorObjectModel>? fundedAmount;

  @JsonKey(name: 'current_amount')
  final List<DonorObjectModel>? currentAmount;
  @JsonKey(name: 'AR_from_farmer')
  final List<DonorObjectModel>? arFromFarmer;
  @JsonKey(name: 'lost_rate_percent')
  final double? lostRate;
  @JsonKey(name: 'cash_total')
  final int? cashTotal;
  @JsonKey(name: 'point_total')
  final int? pointTotal;
  @JsonKey(name: 'funded_total')
  final int? fundedTotal;
  @JsonKey(name: 'current_total')
  final int? currentTotal;
  @JsonKey(name: 'ar_from_farmer_total')
  final int? arFromFarmerTotal;
  @JsonKey(name: 'member_points_total')
  final int? memberPointsTotal;
  @JsonKey(name: 'member_points')
  final List<DonorObjectModel>? memberPoints;
  factory DashboardFinanceModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardFinanceModelFromJson(json);

  DashboardFinanceModel({
    this.currentTotal,
    this.arFromFarmerTotal,
    this.id,
    this.pointAmount,
    this.cashTotal,
    this.pointTotal,
    this.fundedTotal,
    this.cashAmount,
    this.fundedAmount,
    this.lostRate,
    this.currentAmount,
    this.memberPoints,
    this.memberPointsTotal,
    this.arFromFarmer,
  });

  Map<String, dynamic> toJson() => _$DashboardFinanceModelToJson(this);
}

@JsonSerializable()
class DonorObjectModel {
  @JsonKey(name: 'amount')
  final dynamic? amount;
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
class CommitteeInfo {
  @JsonKey(name: 'mm_name')
  final String? mmName;
  @JsonKey(name: 'en_name')
  final String? enName;
  @JsonKey(name: 'phone_no')
  final String? phoneNo;

  factory CommitteeInfo.fromJson(Map<String, dynamic> json) =>
      _$CommitteeInfoFromJson(json);

  CommitteeInfo({this.mmName, this.enName, this.phoneNo});

  Map<String, dynamic> toJson() => _$CommitteeInfoToJson(this);
}

@JsonSerializable()
class DashboardDataModel {
  @JsonKey(name: 'committeeFinance')
  final DashboardFinanceModel? committeeFinance;
  @JsonKey(name: 'commiteeMemberCounts')
  final DashboardMemberModel? committeeMember;
  @JsonKey(name: 'deposit')
  final DashboardDepositModel? deposit;
  @JsonKey(name: 'loanContract')
  final DashboardLoanModel? loanContract;
  @JsonKey(name: 'isTimeToCollectCash')
  final bool? isTimeToCollectCash;
  @JsonKey(name: 'allCommitteeMemberPoint')
  final int? allCommitteeMemberPoint;
  @JsonKey(name: 'allCommitteeMemberAR')
  final int? allCommitteeMemberAR;
  @JsonKey(name: 'csPhoneNo')
  final String? csPhoneNo;
  @JsonKey(name: 'committeeInfo')
  final CommitteeInfo? committeeInfo;

  factory DashboardDataModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardDataModelFromJson(json);

  DashboardDataModel(
      {this.committeeFinance,
      this.committeeMember,
      this.deposit,
      this.loanContract,
      this.isTimeToCollectCash,
      this.allCommitteeMemberPoint,
      this.csPhoneNo,
      this.allCommitteeMemberAR,
      this.committeeInfo});
  Map<String, dynamic> toJson() => _$DashboardDataModelToJson(this);
}

@JsonSerializable()
class DashboardPayloadModel {
  @JsonKey(name: 'data')
  final DashboardDataModel? data;
  @JsonKey(name: 'metadata')
  final MetadataModel? metadata;

  DashboardPayloadModel({
    this.data,
    this.metadata,
  });
  factory DashboardPayloadModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardPayloadModelFromJson(json);
  Map<String, dynamic> toJson() => _$DashboardPayloadModelToJson(this);
}

@JsonSerializable()
class DashboardModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'error')
  final ErrorsModel? error;
  @JsonKey(name: 'payload')
  final DashboardPayloadModel? payload;

  DashboardModel({this.status, this.statusCode, this.error, this.payload});
  factory DashboardModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardModelFromJson(json);
  Map<String, dynamic> toJson() => _$DashboardModelToJson(this);
}
