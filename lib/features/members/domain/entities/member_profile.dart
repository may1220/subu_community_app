// // import 'package:vshop/features/app/entities/metadata.dart';
// import 'package:json_annotation/json_annotation.dart';
// import 'package:vshop/features/app/entities/errors.dart';
// import 'package:vshop/features/app/entities/metadata.dart';

// import 'member_list.dart';
import 'package:json_annotation/json_annotation.dart';
part 'member_profile.g.dart';

@JsonSerializable()
class MemberProfile {
  final String id;
  final String? memberId;
  final String mmName;
  final String phoneNo;
  final String? gender;
  final bool? isDisabled;
  final String? dateOfBirth;
  final dynamic noOfOwnAcre;
  final dynamic noOfRentAcre;
  final String profileImage;
  final String farmTypeName;
  final String cropTypeName;
  final String status;
  final String nrcNo;
  final String positionMmName;
  final String positionEnName;
  final String addressMmName;
  final String addressEnName;
  final int? borrowedCreditPoints;
  final int? usedCreditPoints;
  final int? paybackCredit;
  final int? paybackCash;
  final int? walletBalance;
  final String? contractId;
  final String? contractRefId;
  final String? contractDetailId;
  final String? loanCreatedDate;
  final String? loanStatus;
  final String? paybackDate;
  final String? memberType;
  final String? fatherName;

  MemberProfile(
      {required this.addressMmName,
      this.gender,
      this.isDisabled,
      this.memberType,
      this.dateOfBirth,
      this.borrowedCreditPoints,
      this.usedCreditPoints,
      this.walletBalance,
      this.paybackCredit,
      this.paybackCash,
      this.contractId,
      this.contractRefId,
      this.contractDetailId,
      this.loanCreatedDate,
      this.loanStatus,
      this.paybackDate,
      required this.addressEnName,
      required this.id,
      this.memberId,
      this.fatherName,
      required this.mmName,
      required this.phoneNo,
      required this.noOfOwnAcre,
      required this.noOfRentAcre,
      required this.profileImage,
      required this.farmTypeName,
      required this.cropTypeName,
      required this.status,
      required this.nrcNo,
      required this.positionMmName,
      required this.positionEnName});

  factory MemberProfile.fromJson(Map<String, dynamic> json) =>
      _$MemberProfileFromJson(json);
  Map<String, dynamic> toJson() => _$MemberProfileToJson(this);
}
