import 'dart:io';

import 'package:dartz/dartz.dart';
// import 'package:image_cropper/image_cropper.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/members/data/models/member_change_pin_response.dart';
import 'package:vshop/features/members/data/models/member_profile_upload_model.dart';
import 'package:vshop/features/members/data/models/request_model/member_pin_request.dart';
import 'package:vshop/features/members/data/models/request_model/member_request.dart';
import 'package:vshop/features/members/domain/entities/member_list.dart';
import 'package:vshop/features/members/domain/entities/member_profile.dart';
import 'package:vshop/features/members/domain/repositories/member_repository.dart';

import '../../data/models/member_change_phone_response.dart';
import '../../data/models/request_model/member_change_phone_request.dart';

@LazySingleton()
class MemberUsecase {
  final MemberRepository memberRepository;

  MemberUsecase(this.memberRepository);

  Future<Either<Failure, MembersList>> getMemberList(
      MemberRequest memberRequest) {
    return memberRepository.getMemberList(memberRequest);
  }

  Future<Either<Failure, MembersList>> searchMemberList(
      MemberRequest memberRequest) {
    return memberRepository.searchMemberList(memberRequest);
  }

  Future<Either<Failure, MemberChangePINResponse>> changeMemberPIN(
      MemberChangePINRequest memberRequest, String memberId) {
    return memberRepository.changeMemberPIN(memberRequest, memberId);
  }

  Future<Either<Failure, MemberChangePhoneResponse>> changeMemberPhone(
      MemberChangePhoneRequest memberRequest, String memberId) {
    return memberRepository.changeMemberPhone(memberRequest, memberId);
  }

  Future<Either<Failure, MemberProfile>> getMemberProfile(String memberId) {
    return memberRepository.getmemberProfile(memberId);
  }

  // Future<Either<Failure, MemberProfileUploadModel>> uploadImage(
  //     CroppedFile file, String memberId) {
  //   return memberRepository.uploadImage(file, memberId);
  // }
}
