// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MemberProfile _$MemberProfileFromJson(Map<String, dynamic> json) =>
    MemberProfile(
      addressMmName: json['addressMmName'] as String,
      gender: json['gender'] as String?,
      isDisabled: json['isDisabled'] as bool?,
      memberType: json['memberType'] as String?,
      dateOfBirth: json['dateOfBirth'] as String?,
      borrowedCreditPoints: json['borrowedCreditPoints'] as int?,
      usedCreditPoints: json['usedCreditPoints'] as int?,
      walletBalance: json['walletBalance'] as int?,
      paybackCredit: json['paybackCredit'] as int?,
      paybackCash: json['paybackCash'] as int?,
      contractId: json['contractId'] as String?,
      contractRefId: json['contractRefId'] as String?,
      contractDetailId: json['contractDetailId'] as String?,
      loanCreatedDate: json['loanCreatedDate'] as String?,
      loanStatus: json['loanStatus'] as String?,
      paybackDate: json['paybackDate'] as String?,
      addressEnName: json['addressEnName'] as String,
      id: json['id'] as String,
      memberId: json['memberId'] as String?,
      fatherName: json['fatherName'] as String?,
      mmName: json['mmName'] as String,
      phoneNo: json['phoneNo'] as String,
      noOfOwnAcre: json['noOfOwnAcre'],
      noOfRentAcre: json['noOfRentAcre'],
      profileImage: json['profileImage'] as String,
      farmTypeName: json['farmTypeName'] as String,
      cropTypeName: json['cropTypeName'] as String,
      status: json['status'] as String,
      nrcNo: json['nrcNo'] as String,
      positionMmName: json['positionMmName'] as String,
      positionEnName: json['positionEnName'] as String,
    );

Map<String, dynamic> _$MemberProfileToJson(MemberProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'memberId': instance.memberId,
      'mmName': instance.mmName,
      'phoneNo': instance.phoneNo,
      'gender': instance.gender,
      'isDisabled': instance.isDisabled,
      'dateOfBirth': instance.dateOfBirth,
      'noOfOwnAcre': instance.noOfOwnAcre,
      'noOfRentAcre': instance.noOfRentAcre,
      'profileImage': instance.profileImage,
      'farmTypeName': instance.farmTypeName,
      'cropTypeName': instance.cropTypeName,
      'status': instance.status,
      'nrcNo': instance.nrcNo,
      'positionMmName': instance.positionMmName,
      'positionEnName': instance.positionEnName,
      'addressMmName': instance.addressMmName,
      'addressEnName': instance.addressEnName,
      'borrowedCreditPoints': instance.borrowedCreditPoints,
      'usedCreditPoints': instance.usedCreditPoints,
      'paybackCredit': instance.paybackCredit,
      'paybackCash': instance.paybackCash,
      'walletBalance': instance.walletBalance,
      'contractId': instance.contractId,
      'contractRefId': instance.contractRefId,
      'contractDetailId': instance.contractDetailId,
      'loanCreatedDate': instance.loanCreatedDate,
      'loanStatus': instance.loanStatus,
      'paybackDate': instance.paybackDate,
      'memberType': instance.memberType,
      'fatherName': instance.fatherName,
    };
