// // import 'package:vshop/features/app/entities/metadata.dart';
// import 'package:json_annotation/json_annotation.dart';
// import 'package:vshop/features/app/entities/errors.dart';
// import 'package:vshop/features/app/entities/metadata.dart';

// import 'member_list.dart';
import 'package:json_annotation/json_annotation.dart';
part 'member_profile.g.dart';

@JsonSerializable()
class MemberProfile {
  final String? id;
  final String? memberId;
  final String? mmName;
  final String? phoneNo;
  final String? profileImgPath;
  final String? status;
  final String? nrcNo;
  final int? creditPoints;
  final String? addressMmName;
  final String? addressEnName;

  factory MemberProfile.fromJson(Map<String, dynamic> json) =>
      _$MemberProfileFromJson(json);

  MemberProfile({
    required this.id,
    required this.memberId,
    required this.mmName,
    required this.phoneNo,
    required this.profileImgPath,
    required this.status,
    required this.nrcNo,
    required this.creditPoints,
    required this.addressMmName,
    required this.addressEnName,
  });
  Map<String, dynamic> toJson() => _$MemberProfileToJson(this);
}
