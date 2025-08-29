// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'collect_cash_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

CollectCashParam _$CollectCashParamFromJson(Map<String, dynamic> json) {
  return _CollectCashParam.fromJson(json);
}

/// @nodoc
mixin _$CollectCashParam {
  @JsonKey(name: 'loan_id')
  String get loanId => throw _privateConstructorUsedError;
  @JsonKey(name: 'loan_detail_id')
  String get loanDetailId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CollectCashParamCopyWith<CollectCashParam> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CollectCashParamCopyWith<$Res> {
  factory $CollectCashParamCopyWith(
          CollectCashParam value, $Res Function(CollectCashParam) then) =
      _$CollectCashParamCopyWithImpl<$Res, CollectCashParam>;
  @useResult
  $Res call(
      {@JsonKey(name: 'loan_id') String loanId,
      @JsonKey(name: 'loan_detail_id') String loanDetailId});
}

/// @nodoc
class _$CollectCashParamCopyWithImpl<$Res, $Val extends CollectCashParam>
    implements $CollectCashParamCopyWith<$Res> {
  _$CollectCashParamCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loanId = null,
    Object? loanDetailId = null,
  }) {
    return _then(_value.copyWith(
      loanId: null == loanId
          ? _value.loanId
          : loanId // ignore: cast_nullable_to_non_nullable
              as String,
      loanDetailId: null == loanDetailId
          ? _value.loanDetailId
          : loanDetailId // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_CollectCashParamCopyWith<$Res>
    implements $CollectCashParamCopyWith<$Res> {
  factory _$$_CollectCashParamCopyWith(
          _$_CollectCashParam value, $Res Function(_$_CollectCashParam) then) =
      __$$_CollectCashParamCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'loan_id') String loanId,
      @JsonKey(name: 'loan_detail_id') String loanDetailId});
}

/// @nodoc
class __$$_CollectCashParamCopyWithImpl<$Res>
    extends _$CollectCashParamCopyWithImpl<$Res, _$_CollectCashParam>
    implements _$$_CollectCashParamCopyWith<$Res> {
  __$$_CollectCashParamCopyWithImpl(
      _$_CollectCashParam _value, $Res Function(_$_CollectCashParam) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loanId = null,
    Object? loanDetailId = null,
  }) {
    return _then(_$_CollectCashParam(
      loanId: null == loanId
          ? _value.loanId
          : loanId // ignore: cast_nullable_to_non_nullable
              as String,
      loanDetailId: null == loanDetailId
          ? _value.loanDetailId
          : loanDetailId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_CollectCashParam implements _CollectCashParam {
  _$_CollectCashParam(
      {@JsonKey(name: 'loan_id') required this.loanId,
      @JsonKey(name: 'loan_detail_id') required this.loanDetailId});

  factory _$_CollectCashParam.fromJson(Map<String, dynamic> json) =>
      _$$_CollectCashParamFromJson(json);

  @override
  @JsonKey(name: 'loan_id')
  final String loanId;
  @override
  @JsonKey(name: 'loan_detail_id')
  final String loanDetailId;

  @override
  String toString() {
    return 'CollectCashParam(loanId: $loanId, loanDetailId: $loanDetailId)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_CollectCashParam &&
            (identical(other.loanId, loanId) || other.loanId == loanId) &&
            (identical(other.loanDetailId, loanDetailId) ||
                other.loanDetailId == loanDetailId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, loanId, loanDetailId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_CollectCashParamCopyWith<_$_CollectCashParam> get copyWith =>
      __$$_CollectCashParamCopyWithImpl<_$_CollectCashParam>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_CollectCashParamToJson(
      this,
    );
  }
}

abstract class _CollectCashParam implements CollectCashParam {
  factory _CollectCashParam(
      {@JsonKey(name: 'loan_id') required final String loanId,
      @JsonKey(name: 'loan_detail_id')
      required final String loanDetailId}) = _$_CollectCashParam;

  factory _CollectCashParam.fromJson(Map<String, dynamic> json) =
      _$_CollectCashParam.fromJson;

  @override
  @JsonKey(name: 'loan_id')
  String get loanId;
  @override
  @JsonKey(name: 'loan_detail_id')
  String get loanDetailId;
  @override
  @JsonKey(ignore: true)
  _$$_CollectCashParamCopyWith<_$_CollectCashParam> get copyWith =>
      throw _privateConstructorUsedError;
}

CollectCashRequestModel _$CollectCashRequestModelFromJson(
    Map<String, dynamic> json) {
  return _CollectCashRequestModel.fromJson(json);
}

/// @nodoc
mixin _$CollectCashRequestModel {
  @JsonKey(name: 'chairman_pin')
  String get confirmPin => throw _privateConstructorUsedError;
  @JsonKey(name: 'ott')
  String? get ott => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CollectCashRequestModelCopyWith<CollectCashRequestModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CollectCashRequestModelCopyWith<$Res> {
  factory $CollectCashRequestModelCopyWith(CollectCashRequestModel value,
          $Res Function(CollectCashRequestModel) then) =
      _$CollectCashRequestModelCopyWithImpl<$Res, CollectCashRequestModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'chairman_pin') String confirmPin,
      @JsonKey(name: 'ott') String? ott});
}

/// @nodoc
class _$CollectCashRequestModelCopyWithImpl<$Res,
        $Val extends CollectCashRequestModel>
    implements $CollectCashRequestModelCopyWith<$Res> {
  _$CollectCashRequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? confirmPin = null,
    Object? ott = freezed,
  }) {
    return _then(_value.copyWith(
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
abstract class _$$_CollectCashRequestModelCopyWith<$Res>
    implements $CollectCashRequestModelCopyWith<$Res> {
  factory _$$_CollectCashRequestModelCopyWith(_$_CollectCashRequestModel value,
          $Res Function(_$_CollectCashRequestModel) then) =
      __$$_CollectCashRequestModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'chairman_pin') String confirmPin,
      @JsonKey(name: 'ott') String? ott});
}

/// @nodoc
class __$$_CollectCashRequestModelCopyWithImpl<$Res>
    extends _$CollectCashRequestModelCopyWithImpl<$Res,
        _$_CollectCashRequestModel>
    implements _$$_CollectCashRequestModelCopyWith<$Res> {
  __$$_CollectCashRequestModelCopyWithImpl(_$_CollectCashRequestModel _value,
      $Res Function(_$_CollectCashRequestModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? confirmPin = null,
    Object? ott = freezed,
  }) {
    return _then(_$_CollectCashRequestModel(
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
class _$_CollectCashRequestModel implements _CollectCashRequestModel {
  _$_CollectCashRequestModel(
      {@JsonKey(name: 'chairman_pin') required this.confirmPin,
      @JsonKey(name: 'ott') this.ott});

  factory _$_CollectCashRequestModel.fromJson(Map<String, dynamic> json) =>
      _$$_CollectCashRequestModelFromJson(json);

  @override
  @JsonKey(name: 'chairman_pin')
  final String confirmPin;
  @override
  @JsonKey(name: 'ott')
  final String? ott;

  @override
  String toString() {
    return 'CollectCashRequestModel(confirmPin: $confirmPin, ott: $ott)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_CollectCashRequestModel &&
            (identical(other.confirmPin, confirmPin) ||
                other.confirmPin == confirmPin) &&
            (identical(other.ott, ott) || other.ott == ott));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, confirmPin, ott);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_CollectCashRequestModelCopyWith<_$_CollectCashRequestModel>
      get copyWith =>
          __$$_CollectCashRequestModelCopyWithImpl<_$_CollectCashRequestModel>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_CollectCashRequestModelToJson(
      this,
    );
  }
}

abstract class _CollectCashRequestModel implements CollectCashRequestModel {
  factory _CollectCashRequestModel(
      {@JsonKey(name: 'chairman_pin') required final String confirmPin,
      @JsonKey(name: 'ott') final String? ott}) = _$_CollectCashRequestModel;

  factory _CollectCashRequestModel.fromJson(Map<String, dynamic> json) =
      _$_CollectCashRequestModel.fromJson;

  @override
  @JsonKey(name: 'chairman_pin')
  String get confirmPin;
  @override
  @JsonKey(name: 'ott')
  String? get ott;
  @override
  @JsonKey(ignore: true)
  _$$_CollectCashRequestModelCopyWith<_$_CollectCashRequestModel>
      get copyWith => throw _privateConstructorUsedError;
}
