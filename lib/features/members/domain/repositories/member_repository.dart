import 'package:dartz/dartz.dart';
// import 'package:image_cropper/image_cropper.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/members/data/models/member_change_phone_response.dart';
import 'package:vshop/features/members/data/models/member_change_pin_response.dart';
import 'package:vshop/features/members/data/models/member_profile_upload_model.dart';
import 'package:vshop/features/members/data/models/request_model/member_change_phone_request.dart';
import 'package:vshop/features/members/data/models/request_model/member_pin_request.dart';
import 'package:vshop/features/members/data/models/request_model/member_request.dart';
import 'package:vshop/features/members/domain/entities/member_list.dart';
import 'package:vshop/features/members/domain/entities/member_profile.dart';

abstract class MemberRepository {
  Future<Either<Failure, MembersList>> getMemberList(
      MemberRequest memberRequest);
  Future<Either<Failure, MembersList>> searchMemberList(
      MemberRequest memberRequest);
  Future<Either<Failure, MemberProfile>> getmemberProfile(String memberId);
  Future<Either<Failure, MemberChangePINResponse>> changeMemberPIN(
      MemberChangePINRequest changePINRequest, String memberId);
  // Future<Either<Failure, MemberProfileUploadModel>> uploadImage(
  //     CroppedFile file, String memberId);

  Future<Either<Failure, MemberChangePhoneResponse>> changeMemberPhone(
      MemberChangePhoneRequest memberRequest, String memberId);
}
