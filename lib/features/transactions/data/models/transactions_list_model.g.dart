// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TransactionsModel _$TransactionsModelFromJson(Map<String, dynamic> json) =>
    TransactionsModel(
      id: json['_id'] as String?,
      refId: json['ref_id'] as String?,
      accountId: json['account_id'] as String?,
      accountType: json['account_type'] as String?,
      type: json['type'] as String?,
      decription: json['description'] as String?,
      relatedOfficeId: json['related_office_id'] as String?,
      credit: json['credit'] as int?,
      debit: json['debit'] as int?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$TransactionsModelToJson(TransactionsModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'ref_id': instance.refId,
      'account_id': instance.accountId,
      'account_type': instance.accountType,
      'type': instance.type,
      'description': instance.decription,
      'related_office_id': instance.relatedOfficeId,
      'credit': instance.credit,
      'debit': instance.debit,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

TransactionsDataModel _$TransactionsDataModelFromJson(
        Map<String, dynamic> json) =>
    TransactionsDataModel(
      (json['years'] as List<dynamic>?)?.map((e) => e as int).toList(),
      (json['transcationList'] as List<dynamic>?)
          ?.map((e) => TransactionsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['currrent_year'] as String?,
    );

Map<String, dynamic> _$TransactionsDataModelToJson(
        TransactionsDataModel instance) =>
    <String, dynamic>{
      'transcationList': instance.transactionsList,
      'years': instance.years,
      'currrent_year': instance.currentYear,
    };

TransactionsListPayloadModel _$TransactionsListPayloadModelFromJson(
        Map<String, dynamic> json) =>
    TransactionsListPayloadModel(
      TransactionsDataModel.fromJson(json['data'] as Map<String, dynamic>),
      json['metadata'] == null
          ? null
          : MetadataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TransactionsListPayloadModelToJson(
        TransactionsListPayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

TransactionsListModel _$TransactionsListModelFromJson(
        Map<String, dynamic> json) =>
    TransactionsListModel(
      json['status'] as String?,
      json['status_code'] as int?,
      ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      TransactionsListPayloadModel.fromJson(
          json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TransactionsListModelToJson(
        TransactionsListModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.transactionsListPayloadModel,
    };
