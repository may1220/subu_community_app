part of 'profile_upload_cubit.dart';

@freezed
class ProfileUploadState with _$ProfileUploadState {
  const factory ProfileUploadState.initial() = _Initial;
  const factory ProfileUploadState.loading() = _Loading;
  const factory ProfileUploadState.success(
      {required MemberProfileUploadModel uploadModel}) = _Success;
  const factory ProfileUploadState.error({required Failure failure}) = _Error;
}
