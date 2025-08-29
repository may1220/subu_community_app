// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

MemberRequest _$MemberRequestFromJson(Map<String, dynamic> json) {
  return _MemberRequest.fromJson(json);
}

/// @nodoc
mixin _$MemberRequest {
  @JsonKey(name: 'search_term')
  String? get searchTerm => throw _privateConstructorUsedError;
  @JsonKey(name: 'filters[status]')
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'page_size')
  int? get pageSize => throw _privateConstructorUsedError;
  @JsonKey(name: 'page_no')
  int? get pageNo => throw _privateConstructorUsedError;
  @JsonKey(name: 'filters[is_member_only]')
  bool? get isMemberOnly => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MemberRequestCopyWith<MemberRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MemberRequestCopyWith<$Res> {
  factory $MemberRequestCopyWith(
          MemberRequest value, $Res Function(MemberRequest) then) =
      _$MemberRequestCopyWithImpl<$Res, MemberRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'search_term') String? searchTerm,
      @JsonKey(name: 'filters[status]') String? status,
      @JsonKey(name: 'page_size') int? pageSize,
      @JsonKey(name: 'page_no') int? pageNo,
      @JsonKey(name: 'filters[is_member_only]') bool? isMemberOnly});
}

/// @nodoc
class _$MemberRequestCopyWithImpl<$Res, $Val extends MemberRequest>
    implements $MemberRequestCopyWith<$Res> {
  _$MemberRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? searchTerm = freezed,
    Object? status = freezed,
    Object? pageSize = freezed,
    Object? pageNo = freezed,
    Object? isMemberOnly = freezed,
  }) {
    return _then(_value.copyWith(
      searchTerm: freezed == searchTerm
          ? _value.searchTerm
          : searchTerm // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      pageSize: freezed == pageSize
          ? _value.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int?,
      pageNo: freezed == pageNo
          ? _value.pageNo
          : pageNo // ignore: cast_nullable_to_non_nullable
              as int?,
      isMemberOnly: freezed == isMemberOnly
          ? _value.isMemberOnly
          : isMemberOnly // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_MemberRequestCopyWith<$Res>
    implements $MemberRequestCopyWith<$Res> {
  factory _$$_MemberRequestCopyWith(
          _$_MemberRequest value, $Res Function(_$_MemberRequest) then) =
      __$$_MemberRequestCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'search_term') String? searchTerm,
      @JsonKey(name: 'filters[status]') String? status,
      @JsonKey(name: 'page_size') int? pageSize,
      @JsonKey(name: 'page_no') int? pageNo,
      @JsonKey(name: 'filters[is_member_only]') bool? isMemberOnly});
}

/// @nodoc
class __$$_MemberRequestCopyWithImpl<$Res>
    extends _$MemberRequestCopyWithImpl<$Res, _$_MemberRequest>
    implements _$$_MemberRequestCopyWith<$Res> {
  __$$_MemberRequestCopyWithImpl(
      _$_MemberRequest _value, $Res Function(_$_MemberRequest) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? searchTerm = freezed,
    Object? status = freezed,
    Object? pageSize = freezed,
    Object? pageNo = freezed,
    Object? isMemberOnly = freezed,
  }) {
    return _then(_$_MemberRequest(
      searchTerm: freezed == searchTerm
          ? _value.searchTerm
          : searchTerm // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      pageSize: freezed == pageSize
          ? _value.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int?,
      pageNo: freezed == pageNo
          ? _value.pageNo
          : pageNo // ignore: cast_nullable_to_non_nullable
              as int?,
      isMemberOnly: freezed == isMemberOnly
          ? _value.isMemberOnly
          : isMemberOnly // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_MemberRequest implements _MemberRequest {
  _$_MemberRequest(
      {@JsonKey(name: 'search_term') this.searchTerm,
      @JsonKey(name: 'filters[status]') this.status,
      @JsonKey(name: 'page_size') this.pageSize,
      @JsonKey(name: 'page_no') this.pageNo,
      @JsonKey(name: 'filters[is_member_only]') this.isMemberOnly});

  factory _$_MemberRequest.fromJson(Map<String, dynamic> json) =>
      _$$_MemberRequestFromJson(json);

  @override
  @JsonKey(name: 'search_term')
  final String? searchTerm;
  @override
  @JsonKey(name: 'filters[status]')
  final String? status;
  @override
  @JsonKey(name: 'page_size')
  final int? pageSize;
  @override
  @JsonKey(name: 'page_no')
  final int? pageNo;
  @override
  @JsonKey(name: 'filters[is_member_only]')
  final bool? isMemberOnly;

  @override
  String toString() {
    return 'MemberRequest(searchTerm: $searchTerm, status: $status, pageSize: $pageSize, pageNo: $pageNo, isMemberOnly: $isMemberOnly)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_MemberRequest &&
            (identical(other.searchTerm, searchTerm) ||
                other.searchTerm == searchTerm) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.pageNo, pageNo) || other.pageNo == pageNo) &&
            (identical(other.isMemberOnly, isMemberOnly) ||
                other.isMemberOnly == isMemberOnly));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, searchTerm, status, pageSize, pageNo, isMemberOnly);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_MemberRequestCopyWith<_$_MemberRequest> get copyWith =>
      __$$_MemberRequestCopyWithImpl<_$_MemberRequest>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_MemberRequestToJson(
      this,
    );
  }
}

abstract class _MemberRequest implements MemberRequest {
  factory _MemberRequest(
          {@JsonKey(name: 'search_term') final String? searchTerm,
          @JsonKey(name: 'filters[status]') final String? status,
          @JsonKey(name: 'page_size') final int? pageSize,
          @JsonKey(name: 'page_no') final int? pageNo,
          @JsonKey(name: 'filters[is_member_only]') final bool? isMemberOnly}) =
      _$_MemberRequest;

  factory _MemberRequest.fromJson(Map<String, dynamic> json) =
      _$_MemberRequest.fromJson;

  @override
  @JsonKey(name: 'search_term')
  String? get searchTerm;
  @override
  @JsonKey(name: 'filters[status]')
  String? get status;
  @override
  @JsonKey(name: 'page_size')
  int? get pageSize;
  @override
  @JsonKey(name: 'page_no')
  int? get pageNo;
  @override
  @JsonKey(name: 'filters[is_member_only]')
  bool? get isMemberOnly;
  @override
  @JsonKey(ignore: true)
  _$$_MemberRequestCopyWith<_$_MemberRequest> get copyWith =>
      throw _privateConstructorUsedError;
}
