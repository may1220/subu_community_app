// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'loan_contract_detail_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

LoanContractDetailRequestModel _$LoanContractDetailRequestModelFromJson(
    Map<String, dynamic> json) {
  return _LoanContractDetailRequestModel.fromJson(json);
}

/// @nodoc
mixin _$LoanContractDetailRequestModel {
  String get loanId => throw _privateConstructorUsedError;
  String? get filter => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LoanContractDetailRequestModelCopyWith<LoanContractDetailRequestModel>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoanContractDetailRequestModelCopyWith<$Res> {
  factory $LoanContractDetailRequestModelCopyWith(
          LoanContractDetailRequestModel value,
          $Res Function(LoanContractDetailRequestModel) then) =
      _$LoanContractDetailRequestModelCopyWithImpl<$Res,
          LoanContractDetailRequestModel>;
  @useResult
  $Res call({String loanId, String? filter});
}

/// @nodoc
class _$LoanContractDetailRequestModelCopyWithImpl<$Res,
        $Val extends LoanContractDetailRequestModel>
    implements $LoanContractDetailRequestModelCopyWith<$Res> {
  _$LoanContractDetailRequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loanId = null,
    Object? filter = freezed,
  }) {
    return _then(_value.copyWith(
      loanId: null == loanId
          ? _value.loanId
          : loanId // ignore: cast_nullable_to_non_nullable
              as String,
      filter: freezed == filter
          ? _value.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_LoanContractDetailRequestModelCopyWith<$Res>
    implements $LoanContractDetailRequestModelCopyWith<$Res> {
  factory _$$_LoanContractDetailRequestModelCopyWith(
          _$_LoanContractDetailRequestModel value,
          $Res Function(_$_LoanContractDetailRequestModel) then) =
      __$$_LoanContractDetailRequestModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String loanId, String? filter});
}

/// @nodoc
class __$$_LoanContractDetailRequestModelCopyWithImpl<$Res>
    extends _$LoanContractDetailRequestModelCopyWithImpl<$Res,
        _$_LoanContractDetailRequestModel>
    implements _$$_LoanContractDetailRequestModelCopyWith<$Res> {
  __$$_LoanContractDetailRequestModelCopyWithImpl(
      _$_LoanContractDetailRequestModel _value,
      $Res Function(_$_LoanContractDetailRequestModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loanId = null,
    Object? filter = freezed,
  }) {
    return _then(_$_LoanContractDetailRequestModel(
      loanId: null == loanId
          ? _value.loanId
          : loanId // ignore: cast_nullable_to_non_nullable
              as String,
      filter: freezed == filter
          ? _value.filter
          : filter // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_LoanContractDetailRequestModel
    implements _LoanContractDetailRequestModel {
  _$_LoanContractDetailRequestModel({required this.loanId, this.filter});

  factory _$_LoanContractDetailRequestModel.fromJson(
          Map<String, dynamic> json) =>
      _$$_LoanContractDetailRequestModelFromJson(json);

  @override
  final String loanId;
  @override
  final String? filter;

  @override
  String toString() {
    return 'LoanContractDetailRequestModel(loanId: $loanId, filter: $filter)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_LoanContractDetailRequestModel &&
            (identical(other.loanId, loanId) || other.loanId == loanId) &&
            (identical(other.filter, filter) || other.filter == filter));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, loanId, filter);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_LoanContractDetailRequestModelCopyWith<_$_LoanContractDetailRequestModel>
      get copyWith => __$$_LoanContractDetailRequestModelCopyWithImpl<
          _$_LoanContractDetailRequestModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_LoanContractDetailRequestModelToJson(
      this,
    );
  }
}

abstract class _LoanContractDetailRequestModel
    implements LoanContractDetailRequestModel {
  factory _LoanContractDetailRequestModel(
      {required final String loanId,
      final String? filter}) = _$_LoanContractDetailRequestModel;

  factory _LoanContractDetailRequestModel.fromJson(Map<String, dynamic> json) =
      _$_LoanContractDetailRequestModel.fromJson;

  @override
  String get loanId;
  @override
  String? get filter;
  @override
  @JsonKey(ignore: true)
  _$$_LoanContractDetailRequestModelCopyWith<_$_LoanContractDetailRequestModel>
      get copyWith => throw _privateConstructorUsedError;
}
