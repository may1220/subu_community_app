// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collect_cash_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_CollectCashParam _$$_CollectCashParamFromJson(Map<String, dynamic> json) =>
    _$_CollectCashParam(
      loanId: json['loan_id'] as String,
      loanDetailId: json['loan_detail_id'] as String,
    );

Map<String, dynamic> _$$_CollectCashParamToJson(_$_CollectCashParam instance) =>
    <String, dynamic>{
      'loan_id': instance.loanId,
      'loan_detail_id': instance.loanDetailId,
    };

_$_CollectCashRequestModel _$$_CollectCashRequestModelFromJson(
        Map<String, dynamic> json) =>
    _$_CollectCashRequestModel(
      confirmPin: json['chairman_pin'] as String,
      ott: json['ott'] as String?,
    );

Map<String, dynamic> _$$_CollectCashRequestModelToJson(
        _$_CollectCashRequestModel instance) =>
    <String, dynamic>{
      'chairman_pin': instance.confirmPin,
      'ott': instance.ott,
    };
