// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deposit_contract_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DepositContract _$DepositContractFromJson(Map<String, dynamic> json) =>
    DepositContract(
      id: json['id'] as String?,
      cashAmount: json['cashAmount'] as int?,
      creditPoint: json['creditPoint'] as int?,
      exchangeRate: (json['exchangeRate'] as num?)?.toDouble(),
      depositDate: json['depositDate'] as String?,
      nextDepositDate: json['nextDepositDate'] as String?,
      cashCollectionDate: json['cashCollectionDate'] as String?,
      status: json['status'] as String?,
      depositId: json['depositId'] as String?,
      mmVillageName: json['mmVillageName'] as String?,
      enVillageName: json['enVillageName'] as String?,
      mmOfficeName: json['mmOfficeName'] as String?,
      enOfficeName: json['enOfficeName'] as String?,
      accountantName: json['accountantName'] as String?,
    );

Map<String, dynamic> _$DepositContractToJson(DepositContract instance) =>
    <String, dynamic>{
      'id': instance.id,
      'cashAmount': instance.cashAmount,
      'creditPoint': instance.creditPoint,
      'exchangeRate': instance.exchangeRate,
      'depositDate': instance.depositDate,
      'nextDepositDate': instance.nextDepositDate,
      'cashCollectionDate': instance.cashCollectionDate,
      'status': instance.status,
      'depositId': instance.depositId,
      'mmVillageName': instance.mmVillageName,
      'enVillageName': instance.enVillageName,
      'mmOfficeName': instance.mmOfficeName,
      'enOfficeName': instance.enOfficeName,
      'accountantName': instance.accountantName,
    };

DepositContractListPayload _$DepositContractListPayloadFromJson(
        Map<String, dynamic> json) =>
    DepositContractListPayload(
      data: (json['data'] as List<dynamic>)
          .map((e) => DepositContract.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: json['metadata'] == null
          ? null
          : Metadata.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DepositContractListPayloadToJson(
        DepositContractListPayload instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

DepositContractListResponse _$DepositContractListResponseFromJson(
        Map<String, dynamic> json) =>
    DepositContractListResponse(
      DepositContractListPayload.fromJson(
          json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DepositContractListResponseToJson(
        DepositContractListResponse instance) =>
    <String, dynamic>{
      'payload': instance.payload,
    };
