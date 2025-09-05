import 'dart:io';

import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
// import 'package:image_cropper/image_cropper.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/exception.dart';
import 'package:vshop/core/utils/helper/cryptom.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';
import 'package:vshop/features/members/data/models/member_change_phone_response.dart';
import 'package:vshop/features/members/data/models/member_profile_upload_model.dart';
import 'package:vshop/features/members/data/models/request_model/member_change_phone_request.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/core/utils/helper/network_connection.dart';
import 'package:vshop/features/members/data/datasources/member_datasource.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/features/members/data/mapper/member_list_mapper.dart';
import 'package:vshop/features/members/data/mapper/member_profile_mapper.dart';
import 'package:vshop/features/members/data/models/member_change_pin_response.dart';
import 'package:vshop/features/members/data/models/request_model/member_pin_request.dart';
import 'package:vshop/features/members/data/models/request_model/member_request.dart';
import 'package:vshop/features/members/domain/entities/member_list.dart';
import 'package:vshop/features/members/domain/entities/member_profile.dart';
import 'package:vshop/features/members/domain/repositories/member_repository.dart';

@LazySingleton(as: MemberRepository)
class MemberRepositoryImpl implements MemberRepository {
  final MemberDatasource memberDatasource;

  MemberRepositoryImpl(this.memberDatasource);
  var box = Hive.box<AuthResponse>("login_user");

  @override
  Future<Either<Failure, MembersList>> searchMemberList(
      MemberRequest request) async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        String committeeId = box.get('auth_user')?.userId ?? '';

        var memberResponse =
            await memberDatasource.getMember(committeeId, request);

        MembersList membersList = MemberListMapper.fromModel(memberResponse);
        return Right(membersList);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }

  @override
  Future<Either<Failure, MembersList>> getMemberList(
      MemberRequest request) async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        String committeeId = box.get('auth_user')?.userId ?? '';

        var response = await memberDatasource.getMember(committeeId, request);

        MembersList membersList = MemberListMapper.fromModel(response);
        return Right(membersList);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }

  @override
  Future<Either<Failure, MemberProfile>> getmemberProfile(
      String memberId) async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        String committeeId = box.get('auth_user')?.userId ?? '';

        var response =
            await memberDatasource.getMemberProfile(committeeId, memberId);
        MemberProfile memberProfile = MemberProfileMapper.fromModel(response);
        return Right(memberProfile);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }

  @override
  Future<Either<Failure, MemberChangePINResponse>> changeMemberPIN(
      MemberChangePINRequest changePINRequest, String memberId) async {
    try {
      var encryptedOldPIN = await Cryptom.text(changePINRequest.oldPin!);
      var encryptedNewPIN = await Cryptom.text(changePINRequest.newPin!);

      MemberChangePINRequest requestModel =
          MemberChangePINRequest(encryptedOldPIN, encryptedNewPIN);
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        var response =
            await memberDatasource.changeMemberPIN(requestModel, memberId);

        return Right(response);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }

  // @override
  // Future<Either<Failure, MemberProfileUploadModel>> uploadImage(
  //     CroppedFile file, String memberId) async {
  //   try {
  //     var connected = await getIt<NetworkConnection>().isConnected;
  //     if (connected) {
  //       var response = await memberDatasource.uploadImage(file, memberId);

  //       return Right(response);
  //     } else {
  //       return const Left(
  //           ConnectionFailure('Check network connections', 'no internet!'));
  //     }
  //   } on DioException catch (e) {
  //     return Left(DioExceptions.fromDioError(e).failure);
  //   }
  // }

  @override
  Future<Either<Failure, MemberChangePhoneResponse>> changeMemberPhone(
      MemberChangePhoneRequest memberRequest, String memberId) async {
    try {
      var encryptedNewPIN = await Cryptom.text(memberRequest.memberPin!);

      MemberChangePhoneRequest requestModel = MemberChangePhoneRequest(
          memberId: memberId,
          phoneNo: memberRequest.phoneNo,
          memberPin: encryptedNewPIN);
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        var response =
            await memberDatasource.changeMemberPhone(requestModel, memberId);

        return Right(response);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }
}
