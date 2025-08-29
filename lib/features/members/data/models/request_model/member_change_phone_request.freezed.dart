// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_change_phone_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

MemberChangePhoneRequest _$MemberChangePhoneRequestFromJson(
    Map<String, dynamic> json) {
  return _MemberChangePhoneRequest.fromJson(json);
}

/// @nodoc
mixin _$MemberChangePhoneRequest {
  @JsonKey(name: '_id')
  String? get memberId => throw _privateConstructorUsedError;
  @JsonKey(name: 'phone_no')
  String? get phoneNo => throw _privateConstructorUsedError;
  @JsonKey(name: 'old_pin')
  String? get memberPin => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MemberChangePhoneRequestCopyWith<MemberChangePhoneRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MemberChangePhoneRequestCopyWith<$Res> {
  factory $MemberChangePhoneRequestCopyWith(MemberChangePhoneRequest value,
          $Res Function(MemberChangePhoneRequest) then) =
      _$MemberChangePhoneRequestCopyWithImpl<$Res, MemberChangePhoneRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String? memberId,
      @JsonKey(name: 'phone_no') String? phoneNo,
      @JsonKey(name: 'old_pin') String? memberPin});
}

/// @nodoc
class _$MemberChangePhoneRequestCopyWithImpl<$Res,
        $Val extends MemberChangePhoneRequest>
    implements $MemberChangePhoneRequestCopyWith<$Res> {
  _$MemberChangePhoneRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? memberId = freezed,
    Object? phoneNo = freezed,
    Object? memberPin = freezed,
  }) {
    return _then(_value.copyWith(
      memberId: freezed == memberId
          ? _value.memberId
          : memberId // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNo: freezed == phoneNo
          ? _value.phoneNo
          : phoneNo // ignore: cast_nullable_to_non_nullable
              as String?,
      memberPin: freezed == memberPin
          ? _value.memberPin
          : memberPin // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_MemberChangePhoneRequestCopyWith<$Res>
    implements $MemberChangePhoneRequestCopyWith<$Res> {
  factory _$$_MemberChangePhoneRequestCopyWith(
          _$_MemberChangePhoneRequest value,
          $Res Function(_$_MemberChangePhoneRequest) then) =
      __$$_MemberChangePhoneRequestCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String? memberId,
      @JsonKey(name: 'phone_no') String? phoneNo,
      @JsonKey(name: 'old_pin') String? memberPin});
}

/// @nodoc
class __$$_MemberChangePhoneRequestCopyWithImpl<$Res>
    extends _$MemberChangePhoneRequestCopyWithImpl<$Res,
        _$_MemberChangePhoneRequest>
    implements _$$_MemberChangePhoneRequestCopyWith<$Res> {
  __$$_MemberChangePhoneRequestCopyWithImpl(_$_MemberChangePhoneRequest _value,
      $Res Function(_$_MemberChangePhoneRequest) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? memberId = freezed,
    Object? phoneNo = freezed,
    Object? memberPin = freezed,
  }) {
    return _then(_$_MemberChangePhoneRequest(
      memberId: freezed == memberId
          ? _value.memberId
          : memberId // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNo: freezed == phoneNo
          ? _value.phoneNo
          : phoneNo // ignore: cast_nullable_to_non_nullable
              as String?,
      memberPin: freezed == memberPin
          ? _value.memberPin
          : memberPin // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_MemberChangePhoneRequest implements _MemberChangePhoneRequest {
  _$_MemberChangePhoneRequest(
      {@JsonKey(name: '_id') this.memberId,
      @JsonKey(name: 'phone_no') this.phoneNo,
      @JsonKey(name: 'old_pin') this.memberPin});

  factory _$_MemberChangePhoneRequest.fromJson(Map<String, dynamic> json) =>
      _$$_MemberChangePhoneRequestFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String? memberId;
  @override
  @JsonKey(name: 'phone_no')
  final String? phoneNo;
  @override
  @JsonKey(name: 'old_pin')
  final String? memberPin;

  @override
  String toString() {
    return 'MemberChangePhoneRequest(memberId: $memberId, phoneNo: $phoneNo, memberPin: $memberPin)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_MemberChangePhoneRequest &&
            (identical(other.memberId, memberId) ||
                other.memberId == memberId) &&
            (identical(other.phoneNo, phoneNo) || other.phoneNo == phoneNo) &&
            (identical(other.memberPin, memberPin) ||
                other.memberPin == memberPin));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, memberId, phoneNo, memberPin);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_MemberChangePhoneRequestCopyWith<_$_MemberChangePhoneRequest>
      get copyWith => __$$_MemberChangePhoneRequestCopyWithImpl<
          _$_MemberChangePhoneRequest>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_MemberChangePhoneRequestToJson(
      this,
    );
  }
}

abstract class _MemberChangePhoneRequest implements MemberChangePhoneRequest {
  factory _MemberChangePhoneRequest(
          {@JsonKey(name: '_id') final String? memberId,
          @JsonKey(name: 'phone_no') final String? phoneNo,
          @JsonKey(name: 'old_pin') final String? memberPin}) =
      _$_MemberChangePhoneRequest;

  factory _MemberChangePhoneRequest.fromJson(Map<String, dynamic> json) =
      _$_MemberChangePhoneRequest.fromJson;

  @override
  @JsonKey(name: '_id')
  String? get memberId;
  @override
  @JsonKey(name: 'phone_no')
  String? get phoneNo;
  @override
  @JsonKey(name: 'old_pin')
  String? get memberPin;
  @override
  @JsonKey(ignore: true)
  _$$_MemberChangePhoneRequestCopyWith<_$_MemberChangePhoneRequest>
      get copyWith => throw _privateConstructorUsedError;
}
