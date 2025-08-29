// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TransactionListRequestModel _$TransactionListRequestModelFromJson(
        Map<String, dynamic> json) =>
    TransactionListRequestModel(
      pageSize: json['page_size'] as int?,
      pageNo: json['page_no'] as int?,
      year: json['year'] as int?,
    );

Map<String, dynamic> _$TransactionListRequestModelToJson(
        TransactionListRequestModel instance) =>
    <String, dynamic>{
      'page_size': instance.pageSize,
      'page_no': instance.pageNo,
      'year': instance.year,
    };
