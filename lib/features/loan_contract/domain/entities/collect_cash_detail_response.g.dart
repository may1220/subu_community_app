// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collect_cash_detail_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CollectCashDetailResponse _$CollectCashDetailResponseFromJson(
        Map<String, dynamic> json) =>
    CollectCashDetailResponse(
      remainingBalance: json['remaining_balance'] as int?,
      cashToCollect: json['cash_to_collect'] as int?,
      lentCreditPoint: json['lent_credit_point'] as int?,
    );

Map<String, dynamic> _$CollectCashDetailResponseToJson(
        CollectCashDetailResponse instance) =>
    <String, dynamic>{
      'remaining_balance': instance.remainingBalance,
      'cash_to_collect': instance.cashToCollect,
      'lent_credit_point': instance.lentCreditPoint,
    };
