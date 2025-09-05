import 'dart:io';

// import 'package:image_cropper/image_cropper.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/network/api_service.dart';
import 'package:vshop/features/members/data/models/member_profile_upload_model.dart';
import 'package:vshop/features/members/data/models/models.dart';
import 'package:vshop/features/members/data/models/request_model/member_change_phone_request.dart';

abstract class MemberDatasource {
  Future<MembersListModel> getMember(
      String committeeId, MemberRequest? memberRequest);
  Future<MemberProfileModel> getMemberProfile(
      String committeeId, String memberId);
  Future<MemberChangePINResponse> changeMemberPIN(
      MemberChangePINRequest request, String memberId);
  // Future<MemberProfileUploadModel> uploadImage(
  //     CroppedFile file, String memberId);

  changeMemberPhone(MemberChangePhoneRequest requestModel, String memberId);
}

@LazySingleton(as: MemberDatasource)
class MemberDatasourceImpl implements MemberDatasource {
  final ApiService apiService;
  MemberDatasourceImpl(this.apiService);

  @override
  Future<MembersListModel> getMember(
      String committeeId, MemberRequest? memberRequest) {
    return apiService.getMembers(
        committeeId: committeeId,
        searchTerm: memberRequest?.searchTerm,
        pageSize: memberRequest?.pageSize,
        pageNo: memberRequest?.pageNo,
        isMemberOnly: memberRequest?.isMemberOnly,
        status: memberRequest?.status);
  }

  @override
  Future<MemberProfileModel> getMemberProfile(
      String committeeId, String memberId) {
    return apiService.getMemberProfileWithCardId(
        committeeId: committeeId, memberCardId: memberId);
  }

  @override
  Future<MemberChangePINResponse> changeMemberPIN(
      MemberChangePINRequest request, String memberId) {
    return apiService.changeMemberPIN(memberId, request);
  }

  // @override
  // Future<MemberProfileUploadModel> uploadImage(
  //     CroppedFile file, String memberId) {
  //   var updateFile = File(file.path);
  //   return apiService.profileImageEdit(file: updateFile, memberId: memberId);
  // }

  @override
  changeMemberPhone(MemberChangePhoneRequest requestModel, String memberId) {
    return apiService.changeMemberPhone(memberId, requestModel);
  }
}
