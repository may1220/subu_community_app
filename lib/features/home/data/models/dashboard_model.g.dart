// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActiveLoanContractModel _$ActiveLoanContractModelFromJson(
        Map<String, dynamic> json) =>
    ActiveLoanContractModel(
      id: json['_id'] as String?,
      cashCollectionDate: json['cash_collection_date'] as String?,
    );

Map<String, dynamic> _$ActiveLoanContractModelToJson(
        ActiveLoanContractModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'cash_collection_date': instance.cashCollectionDate,
    };

LastDepositModel _$LastDepositModelFromJson(Map<String, dynamic> json) =>
    LastDepositModel(
      json['_id'] as String?,
      json['next_deposit_date'] as String?,
    );

Map<String, dynamic> _$LastDepositModelToJson(LastDepositModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'next_deposit_date': instance.nextDepositDate,
    };

DashboardLoanModel _$DashboardLoanModelFromJson(Map<String, dynamic> json) =>
    DashboardLoanModel(
      lostRatePercent: (json['lostRatePercent'] as num?)?.toDouble(),
      activeLoanContract: json['activeLoanContract'] == null
          ? null
          : ActiveLoanContractModel.fromJson(
              json['activeLoanContract'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DashboardLoanModelToJson(DashboardLoanModel instance) =>
    <String, dynamic>{
      'lostRatePercent': instance.lostRatePercent,
      'activeLoanContract': instance.activeLoanContract,
    };

DashboardDepositModel _$DashboardDepositModelFromJson(
        Map<String, dynamic> json) =>
    DashboardDepositModel(
      depositCount: json['depositCount'] as int?,
      lastDeposit: json['lastDeposit'] == null
          ? null
          : LastDepositModel.fromJson(
              json['lastDeposit'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DashboardDepositModelToJson(
        DashboardDepositModel instance) =>
    <String, dynamic>{
      'depositCount': instance.depositCount,
      'lastDeposit': instance.lastDeposit,
    };

DashboardMemberModel _$DashboardMemberModelFromJson(
        Map<String, dynamic> json) =>
    DashboardMemberModel(
      total: json['total'] as int?,
      active: json['active'] as int?,
      inactive: json['inactive'] as int?,
      unverified: json['unverified'] as int?,
      male: json['male'] as int?,
      female: json['female'] as int?,
    );

Map<String, dynamic> _$DashboardMemberModelToJson(
        DashboardMemberModel instance) =>
    <String, dynamic>{
      'total': instance.total,
      'active': instance.active,
      'inactive': instance.inactive,
      'unverified': instance.unverified,
      'male': instance.male,
      'female': instance.female,
    };

DashboardFinanceModel _$DashboardFinanceModelFromJson(
        Map<String, dynamic> json) =>
    DashboardFinanceModel(
      currentTotal: json['current_total'] as int?,
      arFromFarmerTotal: json['ar_from_farmer_total'] as int?,
      id: json['_id'] as String?,
      pointAmount: (json['point_amount'] as List<dynamic>?)
          ?.map((e) => DonorObjectModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      cashTotal: json['cash_total'] as int?,
      pointTotal: json['point_total'] as int?,
      fundedTotal: json['funded_total'] as int?,
      cashAmount: (json['cash_amount'] as List<dynamic>?)
          ?.map((e) => DonorObjectModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      fundedAmount: (json['funded_amount'] as List<dynamic>?)
          ?.map((e) => DonorObjectModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      lostRate: (json['lost_rate_percent'] as num?)?.toDouble(),
      currentAmount: (json['current_amount'] as List<dynamic>?)
          ?.map((e) => DonorObjectModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      memberPoints: (json['member_points'] as List<dynamic>?)
          ?.map((e) => DonorObjectModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      memberPointsTotal: json['member_points_total'] as int?,
      arFromFarmer: (json['AR_from_farmer'] as List<dynamic>?)
          ?.map((e) => DonorObjectModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DashboardFinanceModelToJson(
        DashboardFinanceModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'point_amount': instance.pointAmount,
      'cash_amount': instance.cashAmount,
      'funded_amount': instance.fundedAmount,
      'current_amount': instance.currentAmount,
      'AR_from_farmer': instance.arFromFarmer,
      'lost_rate_percent': instance.lostRate,
      'cash_total': instance.cashTotal,
      'point_total': instance.pointTotal,
      'funded_total': instance.fundedTotal,
      'current_total': instance.currentTotal,
      'ar_from_farmer_total': instance.arFromFarmerTotal,
      'member_points_total': instance.memberPointsTotal,
      'member_points': instance.memberPoints,
    };

DonorObjectModel _$DonorObjectModelFromJson(Map<String, dynamic> json) =>
    DonorObjectModel(
      amount: json['amount'],
      donorId: json['donor_id'] as String?,
      donorName: json['donor_name'] as String?,
    );

Map<String, dynamic> _$DonorObjectModelToJson(DonorObjectModel instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'donor_name': instance.donorName,
      'donor_id': instance.donorId,
    };

CommitteeInfo _$CommitteeInfoFromJson(Map<String, dynamic> json) =>
    CommitteeInfo(
      mmName: json['mm_name'] as String?,
      enName: json['en_name'] as String?,
      phoneNo: json['phone_no'] as String?,
    );

Map<String, dynamic> _$CommitteeInfoToJson(CommitteeInfo instance) =>
    <String, dynamic>{
      'mm_name': instance.mmName,
      'en_name': instance.enName,
      'phone_no': instance.phoneNo,
    };

DashboardDataModel _$DashboardDataModelFromJson(Map<String, dynamic> json) =>
    DashboardDataModel(
      committeeFinance: json['committeeFinance'] == null
          ? null
          : DashboardFinanceModel.fromJson(
              json['committeeFinance'] as Map<String, dynamic>),
      committeeMember: json['commiteeMemberCounts'] == null
          ? null
          : DashboardMemberModel.fromJson(
              json['commiteeMemberCounts'] as Map<String, dynamic>),
      deposit: json['deposit'] == null
          ? null
          : DashboardDepositModel.fromJson(
              json['deposit'] as Map<String, dynamic>),
      loanContract: json['loanContract'] == null
          ? null
          : DashboardLoanModel.fromJson(
              json['loanContract'] as Map<String, dynamic>),
      isTimeToCollectCash: json['isTimeToCollectCash'] as bool?,
      allCommitteeMemberPoint: json['allCommitteeMemberPoint'] as int?,
      csPhoneNo: json['csPhoneNo'] as String?,
      allCommitteeMemberAR: json['allCommitteeMemberAR'] as int?,
      committeeInfo: json['committeeInfo'] == null
          ? null
          : CommitteeInfo.fromJson(
              json['committeeInfo'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DashboardDataModelToJson(DashboardDataModel instance) =>
    <String, dynamic>{
      'committeeFinance': instance.committeeFinance,
      'commiteeMemberCounts': instance.committeeMember,
      'deposit': instance.deposit,
      'loanContract': instance.loanContract,
      'isTimeToCollectCash': instance.isTimeToCollectCash,
      'allCommitteeMemberPoint': instance.allCommitteeMemberPoint,
      'allCommitteeMemberAR': instance.allCommitteeMemberAR,
      'csPhoneNo': instance.csPhoneNo,
      'committeeInfo': instance.committeeInfo,
    };

DashboardPayloadModel _$DashboardPayloadModelFromJson(
        Map<String, dynamic> json) =>
    DashboardPayloadModel(
      data: json['data'] == null
          ? null
          : DashboardDataModel.fromJson(json['data'] as Map<String, dynamic>),
      metadata: json['metadata'] == null
          ? null
          : MetadataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DashboardPayloadModelToJson(
        DashboardPayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

DashboardModel _$DashboardModelFromJson(Map<String, dynamic> json) =>
    DashboardModel(
      status: json['status'] as String?,
      statusCode: json['status_code'] as int?,
      error: json['error'] == null
          ? null
          : ErrorsModel.fromJson(json['error'] as Map<String, dynamic>),
      payload: json['payload'] == null
          ? null
          : DashboardPayloadModel.fromJson(
              json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DashboardModelToJson(DashboardModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'error': instance.error,
      'payload': instance.payload,
    };
