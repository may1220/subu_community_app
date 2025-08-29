// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Transactions _$TransactionsFromJson(Map<String, dynamic> json) => Transactions(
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

Map<String, dynamic> _$TransactionsToJson(Transactions instance) =>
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

TransactionsList _$TransactionsListFromJson(Map<String, dynamic> json) =>
    TransactionsList(
      (json['transcationList'] as List<dynamic>?)
          ?.map((e) => Transactions.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['years'] as List<dynamic>?)?.map((e) => e as int).toList(),
      json['currrent_year'] as String,
      Metadata.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TransactionsListToJson(TransactionsList instance) =>
    <String, dynamic>{
      'transcationList': instance.transactionsList,
      'years': instance.years,
      'currrent_year': instance.currentYear,
      'metadata': instance.metadata,
    };
