import 'package:freezed_annotation/freezed_annotation.dart';

part 'member_change_phone_request.freezed.dart';
part 'member_change_phone_request.g.dart';

@freezed
class MemberChangePhoneRequest with _$MemberChangePhoneRequest {
  factory MemberChangePhoneRequest({
    @JsonKey(name: '_id') String? memberId,
    @JsonKey(name: 'phone_no') String? phoneNo,
    @JsonKey(name: 'old_pin') String? memberPin,
  }) = _MemberChangePhoneRequest;

  factory MemberChangePhoneRequest.fromJson(Map<String, dynamic> json) =>
      _$MemberChangePhoneRequestFromJson(json);
}
