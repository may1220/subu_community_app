// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loan_contract_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Member _$MemberFromJson(Map<String, dynamic> json) => Member(
      id: json['_id'] as String,
      memberId: json['member_id'] as String,
      mmMemberName: json['mm_name'] as String,
    );

Map<String, dynamic> _$MemberToJson(Member instance) => <String, dynamic>{
      '_id': instance.id,
      'member_id': instance.memberId,
      'mm_name': instance.mmMemberName,
    };

Count _$CountFromJson(Map<String, dynamic> json) => Count(
      toTransferCount: json['to transfer'] as int?,
      toCollectCount: json['to collect'] as int?,
      paidCount: json['paid'] as int?,
      lostCount: json['lost'] as int?,
    );

Map<String, dynamic> _$CountToJson(Count instance) => <String, dynamic>{
      'to transfer': instance.toTransferCount,
      'to collect': instance.toCollectCount,
      'paid': instance.paidCount,
      'lost': instance.lostCount,
    };

ContractDetail _$ContractDetailFromJson(Map<String, dynamic> json) =>
    ContractDetail(
      borrowedCreditPoint: json['borrowed_credit_point'] as int?,
      usedCreditPoint: json['used_credit_point'] as int?,
      paybackCreditPoint: json['payback_credit_point'] as int?,
      paybackCashAmount: json['payback_cash_amount'] as int?,
      paybackDate: json['payback_date'] as String?,
      status: json['status'] as String?,
      id: json['_id'] as String?,
      member: json['member'] == null
          ? null
          : Member.fromJson(json['member'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ContractDetailToJson(ContractDetail instance) =>
    <String, dynamic>{
      'borrowed_credit_point': instance.borrowedCreditPoint,
      'used_credit_point': instance.usedCreditPoint,
      'payback_credit_point': instance.paybackCreditPoint,
      'payback_cash_amount': instance.paybackCashAmount,
      'payback_date': instance.paybackDate,
      'status': instance.status,
      '_id': instance.id,
      'member': instance.member,
    };

LoanContractDetailResponse _$LoanContractDetailResponseFromJson(
        Map<String, dynamic> json) =>
    LoanContractDetailResponse(
      id: json['_id'] as String?,
      refId: json['ref_id'] as String?,
      lentCreditPoint: json['lent_credit_point'] as int?,
      cashCollectionDate: json['cash_collection_date'] as String?,
      contractDetail: (json['contract_detail'] as List<dynamic>?)
          ?.map((e) => ContractDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: json['status'] as String?,
      lostRatePercent: (json['lost_rate_percent'] as num?)?.toDouble(),
      totalMembers: json['total_members'] as int?,
      count: json['count'] == null
          ? null
          : Count.fromJson(json['count'] as Map<String, dynamic>),
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$LoanContractDetailResponseToJson(
        LoanContractDetailResponse instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'ref_id': instance.refId,
      'lent_credit_point': instance.lentCreditPoint,
      'cash_collection_date': instance.cashCollectionDate,
      'contract_detail': instance.contractDetail,
      'status': instance.status,
      'total_members': instance.totalMembers,
      'count': instance.count,
      'lost_rate_percent': instance.lostRatePercent,
      'created_at': instance.createdAt,
    };
