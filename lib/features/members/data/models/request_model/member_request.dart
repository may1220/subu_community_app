// class MemberRequest {
//   final
// }
import 'package:freezed_annotation/freezed_annotation.dart';
part 'member_request.freezed.dart';
part 'member_request.g.dart';

@freezed
class MemberRequest with _$MemberRequest {
  factory MemberRequest({
    @JsonKey(name: 'search_term') String? searchTerm,
    @JsonKey(name: 'filters[status]') String? status,
    @JsonKey(name: 'page_size') int? pageSize,
    @JsonKey(name: 'page_no') int? pageNo,
    @JsonKey(name: 'filters[is_member_only]') bool? isMemberOnly,
  }) = _MemberRequest;

  factory MemberRequest.fromJson(Map<String, dynamic> json) =>
      _$MemberRequestFromJson(json);
}
