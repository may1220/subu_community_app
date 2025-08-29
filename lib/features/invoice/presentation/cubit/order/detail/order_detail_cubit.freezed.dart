// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_detail_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$OrderDetailState {
  Status get status => throw _privateConstructorUsedError;
  List<Invoice> get invoiceList => throw _privateConstructorUsedError;
  int? get totalAmount => throw _privateConstructorUsedError;
  int? get pointPayAmount => throw _privateConstructorUsedError;
  int? get cashDownAmount =>
      throw _privateConstructorUsedError; // @Default([]) List<Invoice> searchedInvoiceList,
// @Default(false) bool hasReachMax,
// @Default(0) int currentPage,
  Failure get failure => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $OrderDetailStateCopyWith<OrderDetailState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderDetailStateCopyWith<$Res> {
  factory $OrderDetailStateCopyWith(
          OrderDetailState value, $Res Function(OrderDetailState) then) =
      _$OrderDetailStateCopyWithImpl<$Res, OrderDetailState>;
  @useResult
  $Res call(
      {Status status,
      List<Invoice> invoiceList,
      int? totalAmount,
      int? pointPayAmount,
      int? cashDownAmount,
      Failure failure});
}

/// @nodoc
class _$OrderDetailStateCopyWithImpl<$Res, $Val extends OrderDetailState>
    implements $OrderDetailStateCopyWith<$Res> {
  _$OrderDetailStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? invoiceList = null,
    Object? totalAmount = freezed,
    Object? pointPayAmount = freezed,
    Object? cashDownAmount = freezed,
    Object? failure = null,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as Status,
      invoiceList: null == invoiceList
          ? _value.invoiceList
          : invoiceList // ignore: cast_nullable_to_non_nullable
              as List<Invoice>,
      totalAmount: freezed == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as int?,
      pointPayAmount: freezed == pointPayAmount
          ? _value.pointPayAmount
          : pointPayAmount // ignore: cast_nullable_to_non_nullable
              as int?,
      cashDownAmount: freezed == cashDownAmount
          ? _value.cashDownAmount
          : cashDownAmount // ignore: cast_nullable_to_non_nullable
              as int?,
      failure: null == failure
          ? _value.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_InitialCopyWith<$Res>
    implements $OrderDetailStateCopyWith<$Res> {
  factory _$$_InitialCopyWith(
          _$_Initial value, $Res Function(_$_Initial) then) =
      __$$_InitialCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Status status,
      List<Invoice> invoiceList,
      int? totalAmount,
      int? pointPayAmount,
      int? cashDownAmount,
      Failure failure});
}

/// @nodoc
class __$$_InitialCopyWithImpl<$Res>
    extends _$OrderDetailStateCopyWithImpl<$Res, _$_Initial>
    implements _$$_InitialCopyWith<$Res> {
  __$$_InitialCopyWithImpl(_$_Initial _value, $Res Function(_$_Initial) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? invoiceList = null,
    Object? totalAmount = freezed,
    Object? pointPayAmount = freezed,
    Object? cashDownAmount = freezed,
    Object? failure = null,
  }) {
    return _then(_$_Initial(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as Status,
      invoiceList: null == invoiceList
          ? _value._invoiceList
          : invoiceList // ignore: cast_nullable_to_non_nullable
              as List<Invoice>,
      totalAmount: freezed == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as int?,
      pointPayAmount: freezed == pointPayAmount
          ? _value.pointPayAmount
          : pointPayAmount // ignore: cast_nullable_to_non_nullable
              as int?,
      cashDownAmount: freezed == cashDownAmount
          ? _value.cashDownAmount
          : cashDownAmount // ignore: cast_nullable_to_non_nullable
              as int?,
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
      final List<Invoice> invoiceList = const [],
      this.totalAmount,
      this.pointPayAmount,
      this.cashDownAmount,
      this.failure = const UnknownFailure('', '')})
      : _invoiceList = invoiceList;

  @override
  @JsonKey()
  final Status status;
  final List<Invoice> _invoiceList;
  @override
  @JsonKey()
  List<Invoice> get invoiceList {
    if (_invoiceList is EqualUnmodifiableListView) return _invoiceList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_invoiceList);
  }

  @override
  final int? totalAmount;
  @override
  final int? pointPayAmount;
  @override
  final int? cashDownAmount;
// @Default([]) List<Invoice> searchedInvoiceList,
// @Default(false) bool hasReachMax,
// @Default(0) int currentPage,
  @override
  @JsonKey()
  final Failure failure;

  @override
  String toString() {
    return 'OrderDetailState(status: $status, invoiceList: $invoiceList, totalAmount: $totalAmount, pointPayAmount: $pointPayAmount, cashDownAmount: $cashDownAmount, failure: $failure)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Initial &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._invoiceList, _invoiceList) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.pointPayAmount, pointPayAmount) ||
                other.pointPayAmount == pointPayAmount) &&
            (identical(other.cashDownAmount, cashDownAmount) ||
                other.cashDownAmount == cashDownAmount) &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      const DeepCollectionEquality().hash(_invoiceList),
      totalAmount,
      pointPayAmount,
      cashDownAmount,
      failure);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_InitialCopyWith<_$_Initial> get copyWith =>
      __$$_InitialCopyWithImpl<_$_Initial>(this, _$identity);
}

abstract class _Initial implements OrderDetailState {
  const factory _Initial(
      {final Status status,
      final List<Invoice> invoiceList,
      final int? totalAmount,
      final int? pointPayAmount,
      final int? cashDownAmount,
      final Failure failure}) = _$_Initial;

  @override
  Status get status;
  @override
  List<Invoice> get invoiceList;
  @override
  int? get totalAmount;
  @override
  int? get pointPayAmount;
  @override
  int? get cashDownAmount;
  @override // @Default([]) List<Invoice> searchedInvoiceList,
// @Default(false) bool hasReachMax,
// @Default(0) int currentPage,
  Failure get failure;
  @override
  @JsonKey(ignore: true)
  _$$_InitialCopyWith<_$_Initial> get copyWith =>
      throw _privateConstructorUsedError;
}
