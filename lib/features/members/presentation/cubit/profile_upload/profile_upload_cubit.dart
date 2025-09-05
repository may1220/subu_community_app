import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
// import 'package:image_cropper/image_cropper.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/members/data/models/member_profile_upload_model.dart';

import '../../../domain/usecases/member_usecase.dart';

part 'profile_upload_state.dart';
part 'profile_upload_cubit.freezed.dart';

@injectable
class ProfileUploadCubit extends Cubit<ProfileUploadState> {
  MemberUsecase memberUsecase;

  ProfileUploadCubit(this.memberUsecase)
      : super(const ProfileUploadState.initial());

  // Future<void> uploadImage(CroppedFile file, String memberId) async {
  //   emit(const ProfileUploadState.loading());
  //   var result = await memberUsecase.uploadImage(file, memberId);
  //   result.fold((l) => emit(ProfileUploadState.error(failure: l)),
  //       (r) => emit(ProfileUploadState.success(uploadModel: r)));
  // }
}
