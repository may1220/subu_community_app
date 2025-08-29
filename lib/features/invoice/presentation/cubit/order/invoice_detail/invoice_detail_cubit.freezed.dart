// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_detail_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$InvoiceDetailState {
  Status get status => throw _privateConstructorUsedError;
  InvoiceDetail? get invoiceDetail => throw _privateConstructorUsedError;
  Failure get failure => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $InvoiceDetailStateCopyWith<InvoiceDetailState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceDetailStateCopyWith<$Res> {
  factory $InvoiceDetailStateCopyWith(
          InvoiceDetailState value, $Res Function(InvoiceDetailState) then) =
      _$InvoiceDetailStateCopyWithImpl<$Res, InvoiceDetailState>;
  @useResult
  $Res call({Status status, InvoiceDetail? invoiceDetail, Failure failure});
}

/// @nodoc
class _$InvoiceDetailStateCopyWithImpl<$Res, $Val extends InvoiceDetailState>
    implements $InvoiceDetailStateCopyWith<$Res> {
  _$InvoiceDetailStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? invoiceDetail = freezed,
    Object? failure = null,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as Status,
      invoiceDetail: freezed == invoiceDetail
          ? _value.invoiceDetail
          : invoiceDetail // ignore: cast_nullable_to_non_nullable
              as InvoiceDetail?,
      failure: null == failure
          ? _value.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_InitialCopyWith<$Res>
    implements $InvoiceDetailStateCopyWith<$Res> {
  factory _$$_InitialCopyWith(
          _$_Initial value, $Res Function(_$_Initial) then) =
      __$$_InitialCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Status status, InvoiceDetail? invoiceDetail, Failure failure});
}

/// @nodoc
class __$$_InitialCopyWithImpl<$Res>
    extends _$InvoiceDetailStateCopyWithImpl<$Res, _$_Initial>
    implements _$$_InitialCopyWith<$Res> {
  __$$_InitialCopyWithImpl(_$_Initial _value, $Res Function(_$_Initial) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? invoiceDetail = freezed,
    Object? failure = null,
  }) {
    return _then(_$_Initial(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as Status,
      invoiceDetail: freezed == invoiceDetail
          ? _value.invoiceDetail
          : invoiceDetail // ignore: cast_nullable_to_non_nullable
              as InvoiceDetail?,
      failure: null == failure
          ? _value.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure,
    ));
  }
}

/// @nodoc

class _$_Initial implements _Initial {
  const _$_Initial(
      {this.status = Status.initial,
      this.invoiceDetail = null,
      this.failure = const UnknownFailure('', '')});

  @override
  @JsonKey()
  final Status status;
  @override
  @JsonKey()
  final InvoiceDetail? invoiceDetail;
  @override
  @JsonKey()
  final Failure failure;

  @override
  String toString() {
    return 'InvoiceDetailState(status: $status, invoiceDetail: $invoiceDetail, failure: $failure)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Initial &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.invoiceDetail, invoiceDetail) ||
                other.invoiceDetail == invoiceDetail) &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, invoiceDetail, failure);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_InitialCopyWith<_$_Initial> get copyWith =>
      __$$_InitialCopyWithImpl<_$_Initial>(this, _$identity);
}

abstract class _Initial implements InvoiceDetailState {
  const factory _Initial(
      {final Status status,
      final InvoiceDetail? invoiceDetail,
      final Failure failure}) = _$_Initial;

  @override
  Status get status;
  @override
  InvoiceDetail? get invoiceDetail;
  @override
  Failure get failure;
  @override
  @JsonKey(ignore: true)
  _$$_InitialCopyWith<_$_Initial> get copyWith =>
      throw _privateConstructorUsedError;
}
