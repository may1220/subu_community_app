// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

AuthResponse _$AuthResponseFromJson(Map<String, dynamic> json) {
  return _AuthResponse.fromJson(json);
}

/// @nodoc
mixin _$AuthResponse {
  @HiveField(0)
  String? get userId => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get accessToken => throw _privateConstructorUsedError;
  @HiveField(2)
  String? get refreshToken => throw _privateConstructorUsedError;
  @HiveField(3)
  bool? get isFirstLogin => throw _privateConstructorUsedError;
  @HiveField(4)
  String? get username => throw _privateConstructorUsedError;
  @HiveField(5)
  String? get deviceId => throw _privateConstructorUsedError;
  @HiveField(6)
  String? get mmName => throw _privateConstructorUsedError;
  @HiveField(7)
  String? get enName => throw _privateConstructorUsedError;
  @HiveField(8)
  String? get address => throw _privateConstructorUsedError;
  @HiveField(9)
  int? get creditPoint => throw _privateConstructorUsedError;
  @HiveField(12)
  int? get lastTokenTime => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AuthResponseCopyWith<AuthResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthResponseCopyWith<$Res> {
  factory $AuthResponseCopyWith(
          AuthResponse value, $Res Function(AuthResponse) then) =
      _$AuthResponseCopyWithImpl<$Res, AuthResponse>;
  @useResult
  $Res call(
      {@HiveField(0) String? userId,
      @HiveField(1) String? accessToken,
      @HiveField(2) String? refreshToken,
      @HiveField(3) bool? isFirstLogin,
      @HiveField(4) String? username,
      @HiveField(5) String? deviceId,
      @HiveField(6) String? mmName,
      @HiveField(7) String? enName,
      @HiveField(8) String? address,
      @HiveField(9) int? creditPoint,
      @HiveField(12) int? lastTokenTime});
}

/// @nodoc
class _$AuthResponseCopyWithImpl<$Res, $Val extends AuthResponse>
    implements $AuthResponseCopyWith<$Res> {
  _$AuthResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? accessToken = freezed,
    Object? refreshToken = freezed,
    Object? isFirstLogin = freezed,
    Object? username = freezed,
    Object? deviceId = freezed,
    Object? mmName = freezed,
    Object? enName = freezed,
    Object? address = freezed,
    Object? creditPoint = freezed,
    Object? lastTokenTime = freezed,
  }) {
    return _then(_value.copyWith(
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      accessToken: freezed == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String?,
      refreshToken: freezed == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String?,
      isFirstLogin: freezed == isFirstLogin
          ? _value.isFirstLogin
          : isFirstLogin // ignore: cast_nullable_to_non_nullable
              as bool?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceId: freezed == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      mmName: freezed == mmName
          ? _value.mmName
          : mmName // ignore: cast_nullable_to_non_nullable
              as String?,
      enName: freezed == enName
          ? _value.enName
          : enName // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      creditPoint: freezed == creditPoint
          ? _value.creditPoint
          : creditPoint // ignore: cast_nullable_to_non_nullable
              as int?,
      lastTokenTime: freezed == lastTokenTime
          ? _value.lastTokenTime
          : lastTokenTime // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_AuthResponseCopyWith<$Res>
    implements $AuthResponseCopyWith<$Res> {
  factory _$$_AuthResponseCopyWith(
          _$_AuthResponse value, $Res Function(_$_AuthResponse) then) =
      __$$_AuthResponseCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String? userId,
      @HiveField(1) String? accessToken,
      @HiveField(2) String? refreshToken,
      @HiveField(3) bool? isFirstLogin,
      @HiveField(4) String? username,
      @HiveField(5) String? deviceId,
      @HiveField(6) String? mmName,
      @HiveField(7) String? enName,
      @HiveField(8) String? address,
      @HiveField(9) int? creditPoint,
      @HiveField(12) int? lastTokenTime});
}

/// @nodoc
class __$$_AuthResponseCopyWithImpl<$Res>
    extends _$AuthResponseCopyWithImpl<$Res, _$_AuthResponse>
    implements _$$_AuthResponseCopyWith<$Res> {
  __$$_AuthResponseCopyWithImpl(
      _$_AuthResponse _value, $Res Function(_$_AuthResponse) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? accessToken = freezed,
    Object? refreshToken = freezed,
    Object? isFirstLogin = freezed,
    Object? username = freezed,
    Object? deviceId = freezed,
    Object? mmName = freezed,
    Object? enName = freezed,
    Object? address = freezed,
    Object? creditPoint = freezed,
    Object? lastTokenTime = freezed,
  }) {
    return _then(_$_AuthResponse(
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      accessToken: freezed == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String?,
      refreshToken: freezed == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String?,
      isFirstLogin: freezed == isFirstLogin
          ? _value.isFirstLogin
          : isFirstLogin // ignore: cast_nullable_to_non_nullable
              as bool?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceId: freezed == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      mmName: freezed == mmName
          ? _value.mmName
          : mmName // ignore: cast_nullable_to_non_nullable
              as String?,
      enName: freezed == enName
          ? _value.enName
          : enName // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      creditPoint: freezed == creditPoint
          ? _value.creditPoint
          : creditPoint // ignore: cast_nullable_to_non_nullable
              as int?,
      lastTokenTime: freezed == lastTokenTime
          ? _value.lastTokenTime
          : lastTokenTime // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveType(typeId: 0)
class _$_AuthResponse implements _AuthResponse {
  _$_AuthResponse(
      {@HiveField(0) this.userId,
      @HiveField(1) this.accessToken,
      @HiveField(2) this.refreshToken,
      @HiveField(3) this.isFirstLogin,
      @HiveField(4) this.username,
      @HiveField(5) this.deviceId,
      @HiveField(6) this.mmName,
      @HiveField(7) this.enName,
      @HiveField(8) this.address,
      @HiveField(9) this.creditPoint,
      @HiveField(12) this.lastTokenTime});

  factory _$_AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$$_AuthResponseFromJson(json);

  @override
  @HiveField(0)
  final String? userId;
  @override
  @HiveField(1)
  final String? accessToken;
  @override
  @HiveField(2)
  final String? refreshToken;
  @override
  @HiveField(3)
  final bool? isFirstLogin;
  @override
  @HiveField(4)
  final String? username;
  @override
  @HiveField(5)
  final String? deviceId;
  @override
  @HiveField(6)
  final String? mmName;
  @override
  @HiveField(7)
  final String? enName;
  @override
  @HiveField(8)
  final String? address;
  @override
  @HiveField(9)
  final int? creditPoint;
  @override
  @HiveField(12)
  final int? lastTokenTime;

  @override
  String toString() {
    return 'AuthResponse(userId: $userId, accessToken: $accessToken, refreshToken: $refreshToken, isFirstLogin: $isFirstLogin, username: $username, deviceId: $deviceId, mmName: $mmName, enName: $enName, address: $address, creditPoint: $creditPoint, lastTokenTime: $lastTokenTime)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_AuthResponse &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken) &&
            (identical(other.isFirstLogin, isFirstLogin) ||
                other.isFirstLogin == isFirstLogin) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.mmName, mmName) || other.mmName == mmName) &&
            (identical(other.enName, enName) || other.enName == enName) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.creditPoint, creditPoint) ||
                other.creditPoint == creditPoint) &&
            (identical(other.lastTokenTime, lastTokenTime) ||
                other.lastTokenTime == lastTokenTime));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      userId,
      accessToken,
      refreshToken,
      isFirstLogin,
      username,
      deviceId,
      mmName,
      enName,
      address,
      creditPoint,
      lastTokenTime);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_AuthResponseCopyWith<_$_AuthResponse> get copyWith =>
      __$$_AuthResponseCopyWithImpl<_$_AuthResponse>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_AuthResponseToJson(
      this,
    );
  }
}

abstract class _AuthResponse implements AuthResponse {
  factory _AuthResponse(
      {@HiveField(0) final String? userId,
      @HiveField(1) final String? accessToken,
      @HiveField(2) final String? refreshToken,
      @HiveField(3) final bool? isFirstLogin,
      @HiveField(4) final String? username,
      @HiveField(5) final String? deviceId,
      @HiveField(6) final String? mmName,
      @HiveField(7) final String? enName,
      @HiveField(8) final String? address,
      @HiveField(9) final int? creditPoint,
      @HiveField(12) final int? lastTokenTime}) = _$_AuthResponse;

  factory _AuthResponse.fromJson(Map<String, dynamic> json) =
      _$_AuthResponse.fromJson;

  @override
  @HiveField(0)
  String? get userId;
  @override
  @HiveField(1)
  String? get accessToken;
  @override
  @HiveField(2)
  String? get refreshToken;
  @override
  @HiveField(3)
  bool? get isFirstLogin;
  @override
  @HiveField(4)
  String? get username;
  @override
  @HiveField(5)
  String? get deviceId;
  @override
  @HiveField(6)
  String? get mmName;
  @override
  @HiveField(7)
  String? get enName;
  @override
  @HiveField(8)
  String? get address;
  @override
  @HiveField(9)
  int? get creditPoint;
  @override
  @HiveField(12)
  int? get lastTokenTime;
  @override
  @JsonKey(ignore: true)
  _$$_AuthResponseCopyWith<_$_AuthResponse> get copyWith =>
      throw _privateConstructorUsedError;
}
