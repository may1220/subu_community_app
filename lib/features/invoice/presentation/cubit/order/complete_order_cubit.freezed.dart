// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complete_order_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$CompleteOrderState {
  Status get status => throw _privateConstructorUsedError;
  List<OrderEntity> get orderList => throw _privateConstructorUsedError;
  List<OrderEntity> get searchedOrderList => throw _privateConstructorUsedError;
  bool get hasReachMax => throw _privateConstructorUsedError;
  int get currentPage => throw _privateConstructorUsedError;
  Failure get failure => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $CompleteOrderStateCopyWith<CompleteOrderState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompleteOrderStateCopyWith<$Res> {
  factory $CompleteOrderStateCopyWith(
          CompleteOrderState value, $Res Function(CompleteOrderState) then) =
      _$CompleteOrderStateCopyWithImpl<$Res, CompleteOrderState>;
  @useResult
  $Res call(
      {Status status,
      List<OrderEntity> orderList,
      List<OrderEntity> searchedOrderList,
      bool hasReachMax,
      int currentPage,
      Failure failure});
}

/// @nodoc
class _$CompleteOrderStateCopyWithImpl<$Res, $Val extends CompleteOrderState>
    implements $CompleteOrderStateCopyWith<$Res> {
  _$CompleteOrderStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? orderList = null,
    Object? searchedOrderList = null,
    Object? hasReachMax = null,
    Object? currentPage = null,
    Object? failure = null,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as Status,
      orderList: null == orderList
          ? _value.orderList
          : orderList // ignore: cast_nullable_to_non_nullable
              as List<OrderEntity>,
      searchedOrderList: null == searchedOrderList
          ? _value.searchedOrderList
          : searchedOrderList // ignore: cast_nullable_to_non_nullable
              as List<OrderEntity>,
      hasReachMax: null == hasReachMax
          ? _value.hasReachMax
          : hasReachMax // ignore: cast_nullable_to_non_nullable
              as bool,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      failure: null == failure
          ? _value.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_InitialCopyWith<$Res>
    implements $CompleteOrderStateCopyWith<$Res> {
  factory _$$_InitialCopyWith(
          _$_Initial value, $Res Function(_$_Initial) then) =
      __$$_InitialCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Status status,
      List<OrderEntity> orderList,
      List<OrderEntity> searchedOrderList,
      bool hasReachMax,
      int currentPage,
      Failure failure});
}

/// @nodoc
class __$$_InitialCopyWithImpl<$Res>
    extends _$CompleteOrderStateCopyWithImpl<$Res, _$_Initial>
    implements _$$_InitialCopyWith<$Res> {
  __$$_InitialCopyWithImpl(_$_Initial _value, $Res Function(_$_Initial) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? orderList = null,
    Object? searchedOrderList = null,
    Object? hasReachMax = null,
    Object? currentPage = null,
    Object? failure = null,
  }) {
    return _then(_$_Initial(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as Status,
      orderList: null == orderList
          ? _value._orderList
          : orderList // ignore: cast_nullable_to_non_nullable
              as List<OrderEntity>,
      searchedOrderList: null == searchedOrderList
          ? _value._searchedOrderList
          : searchedOrderList // ignore: cast_nullable_to_non_nullable
              as List<OrderEntity>,
      hasReachMax: null == hasReachMax
          ? _value.hasReachMax
          : hasReachMax // ignore: cast_nullable_to_non_nullable
              as bool,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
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
      final List<OrderEntity> orderList = const [],
      final List<OrderEntity> searchedOrderList = const [],
      this.hasReachMax = false,
      this.currentPage = 0,
      this.failure = const UnknownFailure('', '')})
      : _orderList = orderList,
        _searchedOrderList = searchedOrderList;

  @override
  @JsonKey()
  final Status status;
  final List<OrderEntity> _orderList;
  @override
  @JsonKey()
  List<OrderEntity> get orderList {
    if (_orderList is EqualUnmodifiableListView) return _orderList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_orderList);
  }

  final List<OrderEntity> _searchedOrderList;
  @override
  @JsonKey()
  List<OrderEntity> get searchedOrderList {
    if (_searchedOrderList is EqualUnmodifiableListView)
      return _searchedOrderList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_searchedOrderList);
  }

  @override
  @JsonKey()
  final bool hasReachMax;
  @override
  @JsonKey()
  final int currentPage;
  @override
  @JsonKey()
  final Failure failure;

  @override
  String toString() {
    return 'CompleteOrderState(status: $status, orderList: $orderList, searchedOrderList: $searchedOrderList, hasReachMax: $hasReachMax, currentPage: $currentPage, failure: $failure)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_Initial &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._orderList, _orderList) &&
            const DeepCollectionEquality()
                .equals(other._searchedOrderList, _searchedOrderList) &&
            (identical(other.hasReachMax, hasReachMax) ||
                other.hasReachMax == hasReachMax) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      const DeepCollectionEquality().hash(_orderList),
      const DeepCollectionEquality().hash(_searchedOrderList),
      hasReachMax,
      currentPage,
      failure);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_InitialCopyWith<_$_Initial> get copyWith =>
      __$$_InitialCopyWithImpl<_$_Initial>(this, _$identity);
}

abstract class _Initial implements CompleteOrderState {
  const factory _Initial(
      {final Status status,
      final List<OrderEntity> orderList,
      final List<OrderEntity> searchedOrderList,
      final bool hasReachMax,
      final int currentPage,
      final Failure failure}) = _$_Initial;

  @override
  Status get status;
  @override
  List<OrderEntity> get orderList;
  @override
  List<OrderEntity> get searchedOrderList;
  @override
  bool get hasReachMax;
  @override
  int get currentPage;
  @override
  Failure get failure;
  @override
  @JsonKey(ignore: true)
  _$$_InitialCopyWith<_$_Initial> get copyWith =>
      throw _privateConstructorUsedError;
}
