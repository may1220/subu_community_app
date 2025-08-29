// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fundreceived_contract_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FundReceivedContractModel _$FundReceivedContractModelFromJson(
        Map<String, dynamic> json) =>
    FundReceivedContractModel(
      id: json['ref_id'] as String?,
      committeeMmName: json['committee_mm_name'] as String?,
      committeeEmName: json['committee_en_name'] as String?,
      donorName: json['donor_name'] as String?,
      memberCount: json['member_count'] as int?,
      handoverAmount: json['handover_amount'] as int?,
      amountForEachMember: json['amount_for_each_member'] as int?,
      handoverDate: json['handover_date'] as String?,
      createdAt: json['created_at'] as String?,
      transferedBy: json['transfered_by'] as String?,
    );

Map<String, dynamic> _$FundReceivedContractModelToJson(
        FundReceivedContractModel instance) =>
    <String, dynamic>{
      'ref_id': instance.id,
      'committee_mm_name': instance.committeeMmName,
      'committee_en_name': instance.committeeEmName,
      'donor_name': instance.donorName,
      'member_count': instance.memberCount,
      'handover_amount': instance.handoverAmount,
      'amount_for_each_member': instance.amountForEachMember,
      'handover_date': instance.handoverDate,
      'created_at': instance.createdAt,
      'transfered_by': instance.transferedBy,
    };

FundReceivedListPayloadModel _$FundReceivedListPayloadModelFromJson(
        Map<String, dynamic> json) =>
    FundReceivedListPayloadModel(
      data: (json['data'] as List<dynamic>)
          .map((e) =>
              FundReceivedContractModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: json['metadata'] == null
          ? null
          : MetadataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FundReceivedListPayloadModelToJson(
        FundReceivedListPayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

FundReceivedContractListResponseModel
    _$FundReceivedContractListResponseModelFromJson(
            Map<String, dynamic> json) =>
        FundReceivedContractListResponseModel(
          json['status'] as String?,
          json['status_code'] as int?,
          ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
          FundReceivedListPayloadModel.fromJson(
              json['payload'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$FundReceivedContractListResponseModelToJson(
        FundReceivedContractListResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.payload,
    };
