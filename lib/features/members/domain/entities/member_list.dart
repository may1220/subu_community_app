import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vshop/features/app/domain/entities/errors.dart';
import 'package:vshop/features/app/domain/entities/metadata.dart';

part 'member_list.g.dart';

@JsonSerializable()
class FarmType {
  final int? id;
  final String? name;

  FarmType(this.id, this.name);

  factory FarmType.fromJson(Map<String, dynamic> json) =>
      _$FarmTypeFromJson(json);
  Map<String, dynamic> toJson() => _$FarmTypeToJson(this);
}

@JsonSerializable()
class Position {
  final int id;
  final String enName;
  final String mmName;

  Position({required this.id, required this.enName, required this.mmName});

  factory Position.fromJson(Map<String, dynamic> json) =>
      _$PositionFromJson(json);

  Map<String, dynamic> toJson() => _$PositionToJson(this);
}

@JsonSerializable()
class MemberData {
  final String id;
  final String memberId;
  final String mmName;
  final String? nrcNo;
  final FarmType? farmType;
  final String phoneNo;

  final String? profileImagePath;

  final int? coinAmount;
  final String status;
  final String createdAt;
  final Position? position;

  factory MemberData.fromJson(Map<String, dynamic> json) =>
      _$MemberDataFromJson(json);

  MemberData({
    required this.id,
    required this.nrcNo,
    required this.farmType,
    required this.createdAt,
    required this.memberId,
    required this.mmName,
    required this.phoneNo,
    required this.profileImagePath,
    required this.status,
    required this.coinAmount,
    required this.position,
  });
  Map<String, dynamic> toJson() => _$MemberDataToJson(this);
}

@JsonSerializable()
class MemberListPayload {
  @JsonKey(name: 'data')
  final List<MemberData> data;
  @JsonKey(name: 'metadata')
  final Metadata? metadata;

  MemberListPayload({required this.data, required this.metadata});

  factory MemberListPayload.fromJson(Map<String, dynamic> json) =>
      _$MemberListPayloadFromJson(json);
  Map<String, dynamic> toJson() => _$MemberListPayloadToJson(this);
}

@JsonSerializable()
class MembersList {
  final String? status;
  final int? statusCode;
  final Errors errors;
  final MemberListPayload? payload;

  MembersList(this.status, this.statusCode, this.errors, this.payload);

  factory MembersList.fromJson(Map<String, dynamic> json) =>
      _$MembersListFromJson(json);
  Map<String, dynamic> toJson() => _$MembersListToJson(this);
}
