// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transfer_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

TransferCreditRequestModel _$TransferCreditRequestModelFromJson(
    Map<String, dynamic> json) {
  return _TransferCreditRequestModel.fromJson(json);
}

/// @nodoc
mixin _$TransferCreditRequestModel {
  @JsonKey(name: 'loan_id')
  String get loanId => throw _privateConstructorUsedError;
  @JsonKey(name: 'member_id')
  String? get memberId => throw _privateConstructorUsedError;
  @JsonKey(name: 'ott')
  String? get ott => throw _privateConstructorUsedError;
  @JsonKey(name: 'confirm_pin')
  String get confirmPin => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransferCreditRequestModelCopyWith<TransferCreditRequestModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferCreditRequestModelCopyWith<$Res> {
  factory $TransferCreditRequestModelCopyWith(TransferCreditRequestModel value,
          $Res Function(TransferCreditRequestModel) then) =
      _$TransferCreditRequestModelCopyWithImpl<$Res,
          TransferCreditRequestModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'loan_id') String loanId,
      @JsonKey(name: 'member_id') String? memberId,
      @JsonKey(name: 'ott') String? ott,
      @JsonKey(name: 'confirm_pin') String confirmPin});
}

/// @nodoc
class _$TransferCreditRequestModelCopyWithImpl<$Res,
        $Val extends TransferCreditRequestModel>
    implements $TransferCreditRequestModelCopyWith<$Res> {
  _$TransferCreditRequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loanId = null,
    Object? memberId = freezed,
    Object? ott = freezed,
    Object? confirmPin = null,
  }) {
    return _then(_value.copyWith(
      loanId: null == loanId
          ? _value.loanId
          : loanId // ignore: cast_nullable_to_non_nullable
              as String,
      memberId: freezed == memberId
          ? _value.memberId
          : memberId // ignore: cast_nullable_to_non_nullable
              as String?,
      ott: freezed == ott
          ? _value.ott
          : ott // ignore: cast_nullable_to_non_nullable
              as String?,
      confirmPin: null == confirmPin
          ? _value.confirmPin
          : confirmPin // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_TransferCreditRequestModelCopyWith<$Res>
    implements $TransferCreditRequestModelCopyWith<$Res> {
  factory _$$_TransferCreditRequestModelCopyWith(
          _$_TransferCreditRequestModel value,
          $Res Function(_$_TransferCreditRequestModel) then) =
      __$$_TransferCreditRequestModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'loan_id') String loanId,
      @JsonKey(name: 'member_id') String? memberId,
      @JsonKey(name: 'ott') String? ott,
      @JsonKey(name: 'confirm_pin') String confirmPin});
}

/// @nodoc
class __$$_TransferCreditRequestModelCopyWithImpl<$Res>
    extends _$TransferCreditRequestModelCopyWithImpl<$Res,
        _$_TransferCreditRequestModel>
    implements _$$_TransferCreditRequestModelCopyWith<$Res> {
  __$$_TransferCreditRequestModelCopyWithImpl(
      _$_TransferCreditRequestModel _value,
      $Res Function(_$_TransferCreditRequestModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loanId = null,
    Object? memberId = freezed,
    Object? ott = freezed,
    Object? confirmPin = null,
  }) {
    return _then(_$_TransferCreditRequestModel(
      loanId: null == loanId
          ? _value.loanId
          : loanId // ignore: cast_nullable_to_non_nullable
              as String,
      memberId: freezed == memberId
          ? _value.memberId
          : memberId // ignore: cast_nullable_to_non_nullable
              as String?,
      ott: freezed == ott
          ? _value.ott
          : ott // ignore: cast_nullable_to_non_nullable
              as String?,
      confirmPin: null == confirmPin
          ? _value.confirmPin
          : confirmPin // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_TransferCreditRequestModel implements _TransferCreditRequestModel {
  _$_TransferCreditRequestModel(
      {@JsonKey(name: 'loan_id') required this.loanId,
      @JsonKey(name: 'member_id') this.memberId,
      @JsonKey(name: 'ott') this.ott,
      @JsonKey(name: 'confirm_pin') required this.confirmPin});

  factory _$_TransferCreditRequestModel.fromJson(Map<String, dynamic> json) =>
      _$$_TransferCreditRequestModelFromJson(json);

  @override
  @JsonKey(name: 'loan_id')
  final String loanId;
  @override
  @JsonKey(name: 'member_id')
  final String? memberId;
  @override
  @JsonKey(name: 'ott')
  final String? ott;
  @override
  @JsonKey(name: 'confirm_pin')
  final String confirmPin;

  @override
  String toString() {
    return 'TransferCreditRequestModel(loanId: $loanId, memberId: $memberId, ott: $ott, confirmPin: $confirmPin)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_TransferCreditRequestModel &&
            (identical(other.loanId, loanId) || other.loanId == loanId) &&
            (identical(other.memberId, memberId) ||
                other.memberId == memberId) &&
            (identical(other.ott, ott) || other.ott == ott) &&
            (identical(other.confirmPin, confirmPin) ||
                other.confirmPin == confirmPin));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, loanId, memberId, ott, confirmPin);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_TransferCreditRequestModelCopyWith<_$_TransferCreditRequestModel>
      get copyWith => __$$_TransferCreditRequestModelCopyWithImpl<
          _$_TransferCreditRequestModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_TransferCreditRequestModelToJson(
      this,
    );
  }
}

abstract class _TransferCreditRequestModel
    implements TransferCreditRequestModel {
  factory _TransferCreditRequestModel(
          {@JsonKey(name: 'loan_id') required final String loanId,
          @JsonKey(name: 'member_id') final String? memberId,
          @JsonKey(name: 'ott') final String? ott,
          @JsonKey(name: 'confirm_pin') required final String confirmPin}) =
      _$_TransferCreditRequestModel;

  factory _TransferCreditRequestModel.fromJson(Map<String, dynamic> json) =
      _$_TransferCreditRequestModel.fromJson;

  @override
  @JsonKey(name: 'loan_id')
  String get loanId;
  @override
  @JsonKey(name: 'member_id')
  String? get memberId;
  @override
  @JsonKey(name: 'ott')
  String? get ott;
  @override
  @JsonKey(name: 'confirm_pin')
  String get confirmPin;
  @override
  @JsonKey(ignore: true)
  _$$_TransferCreditRequestModelCopyWith<_$_TransferCreditRequestModel>
      get copyWith => throw _privateConstructorUsedError;
}
