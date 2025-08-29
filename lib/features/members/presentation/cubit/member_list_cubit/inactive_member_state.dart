part of 'inactive_member_cubit.dart';

enum InActiveMemberStatus { initial, loading, success, searchSuccess, failure }

class InActiveMemberState extends Equatable {
  final InActiveMemberStatus status;
  final List<MemberData>? members;
  final int? currentPage;
  final List<MemberData>? searchMembers;
  final Failure? failure;
  final bool? hasReachedMax;

  const InActiveMemberState(
      {this.status = InActiveMemberStatus.initial,
      this.currentPage,
      this.members,
      this.hasReachedMax = false,
      this.searchMembers,
      this.failure});

  InActiveMemberState copyWith(
      {InActiveMemberStatus? status,
      List<MemberData>? membersList,
      List<MemberData>? searchMembersList,
      bool? hasReachedMax,
      int? currentPage,
      Failure? failure}) {
    return InActiveMemberState(
        status: status ?? this.status,
        members: membersList ?? members,
        hasReachedMax: hasReachedMax ?? this.hasReachedMax,
        currentPage: currentPage ?? currentPage,
        searchMembers: searchMembersList ?? searchMembers,
        failure: failure ?? this.failure);
  }

  @override
  List<Object?> get props =>
      [status, members, currentPage, hasReachedMax, failure, searchMembers];
}
