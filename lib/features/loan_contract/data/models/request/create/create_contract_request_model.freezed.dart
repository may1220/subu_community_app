// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_contract_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

CreateContractRequestModel _$CreateContractRequestModelFromJson(
    Map<String, dynamic> json) {
  return _CreateContractRequestModel.fromJson(json);
}

/// @nodoc
mixin _$CreateContractRequestModel {
  @JsonKey(name: 'payback_date')
  String get payBackDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'confirm_pin')
  String get confirmPin => throw _privateConstructorUsedError;
  @JsonKey(name: 'ott')
  String? get ott => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateContractRequestModelCopyWith<CreateContractRequestModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateContractRequestModelCopyWith<$Res> {
  factory $CreateContractRequestModelCopyWith(CreateContractRequestModel value,
          $Res Function(CreateContractRequestModel) then) =
      _$CreateContractRequestModelCopyWithImpl<$Res,
          CreateContractRequestModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'payback_date') String payBackDate,
      @JsonKey(name: 'confirm_pin') String confirmPin,
      @JsonKey(name: 'ott') String? ott});
}

/// @nodoc
class _$CreateContractRequestModelCopyWithImpl<$Res,
        $Val extends CreateContractRequestModel>
    implements $CreateContractRequestModelCopyWith<$Res> {
  _$CreateContractRequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? payBackDate = null,
    Object? confirmPin = null,
    Object? ott = freezed,
  }) {
    return _then(_value.copyWith(
      payBackDate: null == payBackDate
          ? _value.payBackDate
          : payBackDate // ignore: cast_nullable_to_non_nullable
              as String,
      confirmPin: null == confirmPin
          ? _value.confirmPin
          : confirmPin // ignore: cast_nullable_to_non_nullable
              as String,
      ott: freezed == ott
          ? _value.ott
          : ott // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_CreateContractRequestModelCopyWith<$Res>
    implements $CreateContractRequestModelCopyWith<$Res> {
  factory _$$_CreateContractRequestModelCopyWith(
          _$_CreateContractRequestModel value,
          $Res Function(_$_CreateContractRequestModel) then) =
      __$$_CreateContractRequestModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'payback_date') String payBackDate,
      @JsonKey(name: 'confirm_pin') String confirmPin,
      @JsonKey(name: 'ott') String? ott});
}

/// @nodoc
class __$$_CreateContractRequestModelCopyWithImpl<$Res>
    extends _$CreateContractRequestModelCopyWithImpl<$Res,
        _$_CreateContractRequestModel>
    implements _$$_CreateContractRequestModelCopyWith<$Res> {
  __$$_CreateContractRequestModelCopyWithImpl(
      _$_CreateContractRequestModel _value,
      $Res Function(_$_CreateContractRequestModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? payBackDate = null,
    Object? confirmPin = null,
    Object? ott = freezed,
  }) {
    return _then(_$_CreateContractRequestModel(
      payBackDate: null == payBackDate
          ? _value.payBackDate
          : payBackDate // ignore: cast_nullable_to_non_nullable
              as String,
      confirmPin: null == confirmPin
          ? _value.confirmPin
          : confirmPin // ignore: cast_nullable_to_non_nullable
              as String,
      ott: freezed == ott
          ? _value.ott
          : ott // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_CreateContractRequestModel implements _CreateContractRequestModel {
  _$_CreateContractRequestModel(
      {@JsonKey(name: 'payback_date') required this.payBackDate,
      @JsonKey(name: 'confirm_pin') required this.confirmPin,
      @JsonKey(name: 'ott') this.ott});

  factory _$_CreateContractRequestModel.fromJson(Map<String, dynamic> json) =>
      _$$_CreateContractRequestModelFromJson(json);

  @override
  @JsonKey(name: 'payback_date')
  final String payBackDate;
  @override
  @JsonKey(name: 'confirm_pin')
  final String confirmPin;
  @override
  @JsonKey(name: 'ott')
  final String? ott;

  @override
  String toString() {
    return 'CreateContractRequestModel(payBackDate: $payBackDate, confirmPin: $confirmPin, ott: $ott)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_CreateContractRequestModel &&
            (identical(other.payBackDate, payBackDate) ||
                other.payBackDate == payBackDate) &&
            (identical(other.confirmPin, confirmPin) ||
                other.confirmPin == confirmPin) &&
            (identical(other.ott, ott) || other.ott == ott));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, payBackDate, confirmPin, ott);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_CreateContractRequestModelCopyWith<_$_CreateContractRequestModel>
      get copyWith => __$$_CreateContractRequestModelCopyWithImpl<
          _$_CreateContractRequestModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_CreateContractRequestModelToJson(
      this,
    );
  }
}

abstract class _CreateContractRequestModel
    implements CreateContractRequestModel {
  factory _CreateContractRequestModel(
      {@JsonKey(name: 'payback_date') required final String payBackDate,
      @JsonKey(name: 'confirm_pin') required final String confirmPin,
      @JsonKey(name: 'ott') final String? ott}) = _$_CreateContractRequestModel;

  factory _CreateContractRequestModel.fromJson(Map<String, dynamic> json) =
      _$_CreateContractRequestModel.fromJson;

  @override
  @JsonKey(name: 'payback_date')
  String get payBackDate;
  @override
  @JsonKey(name: 'confirm_pin')
  String get confirmPin;
  @override
  @JsonKey(name: 'ott')
  String? get ott;
  @override
  @JsonKey(ignore: true)
  _$$_CreateContractRequestModelCopyWith<_$_CreateContractRequestModel>
      get copyWith => throw _privateConstructorUsedError;
}
