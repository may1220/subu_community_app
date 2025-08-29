import 'package:freezed_annotation/freezed_annotation.dart';

part 'member_pin_request.freezed.dart';
part 'member_pin_request.g.dart';

@freezed
class MemberChangePINRequest with _$MemberChangePINRequest {
  factory MemberChangePINRequest(
    @JsonKey(name: 'old_pin') String? oldPin,
    @JsonKey(name: 'new_pin') String? newPin,
  ) = _MemberChangePINRequest;

  factory MemberChangePINRequest.fromJson(Map<String, dynamic> json) =>
      _$MemberChangePINRequestFromJson(json);
}
