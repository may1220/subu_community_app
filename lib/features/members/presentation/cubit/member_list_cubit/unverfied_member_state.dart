part of 'unverfied_member_cubit.dart';

enum UnverifiedMemberStatus {
  initial,
  loading,
  success,
  searchSuccess,
  failure
}

class UnverfiedMemberState extends Equatable {
  final UnverifiedMemberStatus status;
  final List<MemberData>? members;
  final int? currentPage;
  final bool? hasReachedMax;

  final List<MemberData>? searchMembers;
  final Failure? failure;
  const UnverfiedMemberState(
      {this.status = UnverifiedMemberStatus.initial,
      this.currentPage,
      this.hasReachedMax = false,
      this.members,
      this.searchMembers,
      this.failure});

  UnverfiedMemberState copyWith(
      {UnverifiedMemberStatus? status,
      int? currentPage,
      bool? hasReachedMax,
      List<MemberData>? membersList,
      List<MemberData>? searchMembersList,
      Failure? failure}) {
    return UnverfiedMemberState(
        status: status ?? this.status,
        hasReachedMax: hasReachedMax ?? this.hasReachedMax,
        currentPage: currentPage ?? this.currentPage,
        members: membersList ?? members,
        searchMembers: searchMembersList ?? searchMembers,
        failure: failure ?? failure);
  }

  @override
  List<Object?> get props =>
      [status, currentPage, members, failure, searchMembers];
}
