// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_contract_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_CreateContractRequestModel _$$_CreateContractRequestModelFromJson(
        Map<String, dynamic> json) =>
    _$_CreateContractRequestModel(
      payBackDate: json['payback_date'] as String,
      confirmPin: json['confirm_pin'] as String,
      ott: json['ott'] as String?,
    );

Map<String, dynamic> _$$_CreateContractRequestModelToJson(
        _$_CreateContractRequestModel instance) =>
    <String, dynamic>{
      'payback_date': instance.payBackDate,
      'confirm_pin': instance.confirmPin,
      'ott': instance.ott,
    };
