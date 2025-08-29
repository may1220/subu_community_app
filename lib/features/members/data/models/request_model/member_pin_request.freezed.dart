// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_pin_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

MemberChangePINRequest _$MemberChangePINRequestFromJson(
    Map<String, dynamic> json) {
  return _MemberChangePINRequest.fromJson(json);
}

/// @nodoc
mixin _$MemberChangePINRequest {
  @JsonKey(name: 'old_pin')
  String? get oldPin => throw _privateConstructorUsedError;
  @JsonKey(name: 'new_pin')
  String? get newPin => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MemberChangePINRequestCopyWith<MemberChangePINRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MemberChangePINRequestCopyWith<$Res> {
  factory $MemberChangePINRequestCopyWith(MemberChangePINRequest value,
          $Res Function(MemberChangePINRequest) then) =
      _$MemberChangePINRequestCopyWithImpl<$Res, MemberChangePINRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'old_pin') String? oldPin,
      @JsonKey(name: 'new_pin') String? newPin});
}

/// @nodoc
class _$MemberChangePINRequestCopyWithImpl<$Res,
        $Val extends MemberChangePINRequest>
    implements $MemberChangePINRequestCopyWith<$Res> {
  _$MemberChangePINRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? oldPin = freezed,
    Object? newPin = freezed,
  }) {
    return _then(_value.copyWith(
      oldPin: freezed == oldPin
          ? _value.oldPin
          : oldPin // ignore: cast_nullable_to_non_nullable
              as String?,
      newPin: freezed == newPin
          ? _value.newPin
          : newPin // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_MemberChangePINRequestCopyWith<$Res>
    implements $MemberChangePINRequestCopyWith<$Res> {
  factory _$$_MemberChangePINRequestCopyWith(_$_MemberChangePINRequest value,
          $Res Function(_$_MemberChangePINRequest) then) =
      __$$_MemberChangePINRequestCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'old_pin') String? oldPin,
      @JsonKey(name: 'new_pin') String? newPin});
}

/// @nodoc
class __$$_MemberChangePINRequestCopyWithImpl<$Res>
    extends _$MemberChangePINRequestCopyWithImpl<$Res,
        _$_MemberChangePINRequest>
    implements _$$_MemberChangePINRequestCopyWith<$Res> {
  __$$_MemberChangePINRequestCopyWithImpl(_$_MemberChangePINRequest _value,
      $Res Function(_$_MemberChangePINRequest) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? oldPin = freezed,
    Object? newPin = freezed,
  }) {
    return _then(_$_MemberChangePINRequest(
      freezed == oldPin
          ? _value.oldPin
          : oldPin // ignore: cast_nullable_to_non_nullable
              as String?,
      freezed == newPin
          ? _value.newPin
          : newPin // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_MemberChangePINRequest implements _MemberChangePINRequest {
  _$_MemberChangePINRequest(@JsonKey(name: 'old_pin') this.oldPin,
      @JsonKey(name: 'new_pin') this.newPin);

  factory _$_MemberChangePINRequest.fromJson(Map<String, dynamic> json) =>
      _$$_MemberChangePINRequestFromJson(json);

  @override
  @JsonKey(name: 'old_pin')
  final String? oldPin;
  @override
  @JsonKey(name: 'new_pin')
  final String? newPin;

  @override
  String toString() {
    return 'MemberChangePINRequest(oldPin: $oldPin, newPin: $newPin)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_MemberChangePINRequest &&
            (identical(other.oldPin, oldPin) || other.oldPin == oldPin) &&
            (identical(other.newPin, newPin) || other.newPin == newPin));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, oldPin, newPin);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_MemberChangePINRequestCopyWith<_$_MemberChangePINRequest> get copyWith =>
      __$$_MemberChangePINRequestCopyWithImpl<_$_MemberChangePINRequest>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_MemberChangePINRequestToJson(
      this,
    );
  }
}

abstract class _MemberChangePINRequest implements MemberChangePINRequest {
  factory _MemberChangePINRequest(
          @JsonKey(name: 'old_pin') final String? oldPin,
          @JsonKey(name: 'new_pin') final String? newPin) =
      _$_MemberChangePINRequest;

  factory _MemberChangePINRequest.fromJson(Map<String, dynamic> json) =
      _$_MemberChangePINRequest.fromJson;

  @override
  @JsonKey(name: 'old_pin')
  String? get oldPin;
  @override
  @JsonKey(name: 'new_pin')
  String? get newPin;
  @override
  @JsonKey(ignore: true)
  _$$_MemberChangePINRequestCopyWith<_$_MemberChangePINRequest> get copyWith =>
      throw _privateConstructorUsedError;
}
