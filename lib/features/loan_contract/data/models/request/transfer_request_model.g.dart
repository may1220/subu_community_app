// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_TransferCreditRequestModel _$$_TransferCreditRequestModelFromJson(
        Map<String, dynamic> json) =>
    _$_TransferCreditRequestModel(
      loanId: json['loan_id'] as String,
      memberId: json['member_id'] as String?,
      ott: json['ott'] as String?,
      confirmPin: json['confirm_pin'] as String,
    );

Map<String, dynamic> _$$_TransferCreditRequestModelToJson(
        _$_TransferCreditRequestModel instance) =>
    <String, dynamic>{
      'loan_id': instance.loanId,
      'member_id': instance.memberId,
      'ott': instance.ott,
      'confirm_pin': instance.confirmPin,
    };
