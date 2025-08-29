// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListRequestModel _$ListRequestModelFromJson(Map<String, dynamic> json) =>
    ListRequestModel(
      pageSize: json['page_size'] as int?,
      pageNo: json['page_no'] as int?,
      searchTerm: json['search_term'] as String?,
    );

Map<String, dynamic> _$ListRequestModelToJson(ListRequestModel instance) =>
    <String, dynamic>{
      'page_size': instance.pageSize,
      'page_no': instance.pageNo,
      'search_term': instance.searchTerm,
    };
