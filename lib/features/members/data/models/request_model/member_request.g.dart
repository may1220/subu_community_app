// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_MemberRequest _$$_MemberRequestFromJson(Map<String, dynamic> json) =>
    _$_MemberRequest(
      searchTerm: json['search_term'] as String?,
      status: json['filters[status]'] as String?,
      pageSize: json['page_size'] as int?,
      pageNo: json['page_no'] as int?,
      isMemberOnly: json['filters[is_member_only]'] as bool?,
    );

Map<String, dynamic> _$$_MemberRequestToJson(_$_MemberRequest instance) =>
    <String, dynamic>{
      'search_term': instance.searchTerm,
      'filters[status]': instance.status,
      'page_size': instance.pageSize,
      'page_no': instance.pageNo,
      'filters[is_member_only]': instance.isMemberOnly,
    };
