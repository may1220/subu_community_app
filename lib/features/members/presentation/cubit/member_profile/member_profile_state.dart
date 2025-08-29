part of 'member_profile_cubit.dart';

enum MemberProfileStatus { initial, loading, success, failure }

class MemberProfileState extends Equatable {
  final MemberProfileStatus status;
  final MemberProfile? memberProfile;
  final Failure? failure;
  const MemberProfileState(
      {this.status = MemberProfileStatus.initial,
      this.memberProfile,
      this.failure});

  MemberProfileState copyWith(
      {MemberProfileStatus? status,
      MemberProfile? memberProfile,
      Failure? failure}) {
    return MemberProfileState(
        status: status ?? this.status,
        memberProfile: memberProfile ?? this.memberProfile,
        failure: failure ?? this.failure);
  }

  @override
  List<Object?> get props => [
        status,
        memberProfile,
        failure,
      ];
}
