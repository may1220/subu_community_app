// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contract_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

ContractRequestModel _$ContractRequestModelFromJson(Map<String, dynamic> json) {
  return _ContractRequestModel.fromJson(json);
}

/// @nodoc
mixin _$ContractRequestModel {
  @JsonKey(name: 'page_size')
  int? get pageSize => throw _privateConstructorUsedError;
  @JsonKey(name: 'page_no')
  int? get pageNo => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ContractRequestModelCopyWith<ContractRequestModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContractRequestModelCopyWith<$Res> {
  factory $ContractRequestModelCopyWith(ContractRequestModel value,
          $Res Function(ContractRequestModel) then) =
      _$ContractRequestModelCopyWithImpl<$Res, ContractRequestModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'page_size') int? pageSize,
      @JsonKey(name: 'page_no') int? pageNo});
}

/// @nodoc
class _$ContractRequestModelCopyWithImpl<$Res,
        $Val extends ContractRequestModel>
    implements $ContractRequestModelCopyWith<$Res> {
  _$ContractRequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pageSize = freezed,
    Object? pageNo = freezed,
  }) {
    return _then(_value.copyWith(
      pageSize: freezed == pageSize
          ? _value.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int?,
      pageNo: freezed == pageNo
          ? _value.pageNo
          : pageNo // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_ContractRequestModelCopyWith<$Res>
    implements $ContractRequestModelCopyWith<$Res> {
  factory _$$_ContractRequestModelCopyWith(_$_ContractRequestModel value,
          $Res Function(_$_ContractRequestModel) then) =
      __$$_ContractRequestModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'page_size') int? pageSize,
      @JsonKey(name: 'page_no') int? pageNo});
}

/// @nodoc
class __$$_ContractRequestModelCopyWithImpl<$Res>
    extends _$ContractRequestModelCopyWithImpl<$Res, _$_ContractRequestModel>
    implements _$$_ContractRequestModelCopyWith<$Res> {
  __$$_ContractRequestModelCopyWithImpl(_$_ContractRequestModel _value,
      $Res Function(_$_ContractRequestModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pageSize = freezed,
    Object? pageNo = freezed,
  }) {
    return _then(_$_ContractRequestModel(
      pageSize: freezed == pageSize
          ? _value.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int?,
      pageNo: freezed == pageNo
          ? _value.pageNo
          : pageNo // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_ContractRequestModel implements _ContractRequestModel {
  _$_ContractRequestModel(
      {@JsonKey(name: 'page_size') this.pageSize,
      @JsonKey(name: 'page_no') this.pageNo});

  factory _$_ContractRequestModel.fromJson(Map<String, dynamic> json) =>
      _$$_ContractRequestModelFromJson(json);

  @override
  @JsonKey(name: 'page_size')
  final int? pageSize;
  @override
  @JsonKey(name: 'page_no')
  final int? pageNo;

  @override
  String toString() {
    return 'ContractRequestModel(pageSize: $pageSize, pageNo: $pageNo)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_ContractRequestModel &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.pageNo, pageNo) || other.pageNo == pageNo));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, pageSize, pageNo);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_ContractRequestModelCopyWith<_$_ContractRequestModel> get copyWith =>
      __$$_ContractRequestModelCopyWithImpl<_$_ContractRequestModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_ContractRequestModelToJson(
      this,
    );
  }
}

abstract class _ContractRequestModel implements ContractRequestModel {
  factory _ContractRequestModel(
      {@JsonKey(name: 'page_size') final int? pageSize,
      @JsonKey(name: 'page_no') final int? pageNo}) = _$_ContractRequestModel;

  factory _ContractRequestModel.fromJson(Map<String, dynamic> json) =
      _$_ContractRequestModel.fromJson;

  @override
  @JsonKey(name: 'page_size')
  int? get pageSize;
  @override
  @JsonKey(name: 'page_no')
  int? get pageNo;
  @override
  @JsonKey(ignore: true)
  _$$_ContractRequestModelCopyWith<_$_ContractRequestModel> get copyWith =>
      throw _privateConstructorUsedError;
}
