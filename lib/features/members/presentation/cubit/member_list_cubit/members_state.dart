part of 'members_cubit.dart';

enum MemberStatus { initial, loading, success, searchSuccess, failure }

class MembersState extends Equatable {
  final MemberStatus status;
  final List<MemberData>? managers;
  final List<MemberData>? members;
  final List<MemberData>? searchMembers;
  final int? currentPage;
  final bool? hasReachedMax;
  final Failure? failure;
  const MembersState(
      {this.status = MemberStatus.initial,
      this.currentPage,
      this.managers,
      this.hasReachedMax = false,
      this.members,
      this.searchMembers,
      this.failure});

  MembersState copyWith(
      {MemberStatus? status,
      int? currentPage,
      List<MemberData>? managerList,
      List<MemberData>? membersList,
      bool? hasReachedMax,
      List<MemberData>? searchMembersList,
      Failure? failure}) {
    return MembersState(
        status: status ?? this.status,
        currentPage: currentPage ?? currentPage,
        managers: managerList ?? managers,
        members: membersList ?? members,
        hasReachedMax: hasReachedMax ?? this.hasReachedMax,
        searchMembers: searchMembersList ?? searchMembers,
        failure: failure ?? failure);
  }

  @override
  List<Object?> get props => [
        status,
        members,
        managers,
        hasReachedMax,
        currentPage,
        failure,
        searchMembers
      ];
}
