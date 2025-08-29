// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deposit_contract_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DepositContractModel _$DepositContractModelFromJson(
        Map<String, dynamic> json) =>
    DepositContractModel(
      id: json['_id'] as String?,
      cashAmount: json['cash_amount'] as int?,
      crediPoint: json['credit_point'] as int?,
      exchangeRate: (json['exchange_rate'] as num?)?.toDouble(),
      depositDate: json['deposit_date'] as String?,
      nextDepositDate: json['next_deposit_date'] as String?,
      cashCollectionDate: json['cash_collection_date'] as String?,
      status: json['status'] as String?,
      depositId: json['deposit_id'] as String?,
      mmVillageName: json['mm_committee_name'] as String?,
      enVillageName: json['en_committee_name'] as String?,
      mmOfficeName: json['mm_office_name'] as String?,
      enOfficeName: json['en_office_name'] as String?,
      accountantName: json['accountant_name'] as String?,
    );

Map<String, dynamic> _$DepositContractModelToJson(
        DepositContractModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'cash_amount': instance.cashAmount,
      'credit_point': instance.crediPoint,
      'exchange_rate': instance.exchangeRate,
      'deposit_date': instance.depositDate,
      'next_deposit_date': instance.nextDepositDate,
      'cash_collection_date': instance.cashCollectionDate,
      'status': instance.status,
      'deposit_id': instance.depositId,
      'mm_committee_name': instance.mmVillageName,
      'en_committee_name': instance.enVillageName,
      'mm_office_name': instance.mmOfficeName,
      'en_office_name': instance.enOfficeName,
      'accountant_name': instance.accountantName,
    };

DepositContractListPayloadModel _$DepositContractListPayloadModelFromJson(
        Map<String, dynamic> json) =>
    DepositContractListPayloadModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => DepositContractModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: json['metadata'] == null
          ? null
          : MetadataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DepositContractListPayloadModelToJson(
        DepositContractListPayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

DepositContractListResponseModel _$DepositContractListResponseModelFromJson(
        Map<String, dynamic> json) =>
    DepositContractListResponseModel(
      json['status'] as String?,
      json['status_code'] as int?,
      ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      DepositContractListPayloadModel.fromJson(
          json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DepositContractListResponseModelToJson(
        DepositContractListResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.payload,
    };
