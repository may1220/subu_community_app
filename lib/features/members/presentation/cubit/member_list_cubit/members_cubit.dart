import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/members/data/models/request_model/member_request.dart';
import 'package:vshop/features/members/domain/entities/member_list.dart';
import 'package:vshop/features/members/domain/usecases/member_usecase.dart';

part 'members_state.dart';

@injectable
class MembersCubit extends Cubit<MembersState> {
  final MemberUsecase memberUsecase;
  MembersCubit(this.memberUsecase)
      : super(const MembersState(status: MemberStatus.initial));

  int pageSize = 10;
  Future<void> onRefreshMemberList(BuildContext context) async {
    // emit(state.copyWith(status: MemberStatus.loading));

    getMemberList();
  }

  Future<void> getMemberList() async {
    // if (state.status == MemberStatus.initial) {
    //   emit(state.copyWith(status: MemberStatus.loading));
    // }
    emit(state.copyWith(status: MemberStatus.loading));

    var managerOnly =
        MemberRequest(isMemberOnly: false, status: MemberTab.active);
    var managerResult = await memberUsecase.getMemberList(managerOnly);
    managerResult.fold(
        (l) => emit(state.copyWith(status: MemberStatus.failure, failure: l)),
        ((r) {
      emit(state.copyWith(
          status: MemberStatus.success, managerList: r.payload!.data));
    }));

    var activeMember = MemberRequest(
        isMemberOnly: true,
        pageNo: 1,
        pageSize: pageSize,
        status: MemberTab.active);
    var result = await memberUsecase.getMemberList(activeMember);
    result.fold(
        (l) => emit(state.copyWith(status: MemberStatus.failure, failure: l)),
        ((r) {
      emit(state.copyWith(
          hasReachedMax: r.payload!.metadata!.totalPages ==
              r.payload!.metadata!.currentPage,
          status: MemberStatus.success,
          currentPage: r.payload!.metadata == null
              ? null
              : r.payload!.metadata!.currentPage!,
          membersList: r.payload!.data));
    }));
  }

  Future<void> loadMoreMemberList() async {
    if (state.hasReachedMax ?? false) return;

    var activeMember = MemberRequest(
        isMemberOnly: true,
        pageNo: (state.currentPage ?? 1) + 1,
        pageSize: pageSize,
        status: MemberTab.active);
    var result = await memberUsecase.getMemberList(activeMember);
    result.fold(
        (l) => emit(state.copyWith(status: MemberStatus.failure, failure: l)),
        ((r) => emit(state.copyWith(
            status: MemberStatus.success,
            hasReachedMax: r.payload!.metadata!.totalPages ==
                r.payload!.metadata!.currentPage,
            currentPage: r.payload!.data.isNotEmpty
                ? (r.payload!.metadata == null
                    ? null
                    : r.payload!.metadata!.currentPage!)
                : state.currentPage,
            membersList: state.members == null
                ? r.payload!.data
                : List.of(state.members!)
              ..addAll(r.payload!.data)))));
  }

  Future<void> searchMemberList(String searchTearm) async {
    emit(state.copyWith(status: MemberStatus.loading));

    var request =
        MemberRequest(status: MemberTab.active, searchTerm: searchTearm);

    var result = await memberUsecase.searchMemberList(request);
    result.fold(
        (l) => emit(state.copyWith(status: MemberStatus.failure, failure: l)),
        (r) => emit(state.copyWith(
            status: MemberStatus.searchSuccess,
            searchMembersList: r.payload!.data)));
  }

  void clearSearch() {
    emit(state.copyWith(
        status: MemberStatus.success,
        managerList: state.managers,
        membersList: state.members));
  }
}

class MemberTab {
  static String active = 'active';
  static String inactive = 'inactive';
  static String unverified = 'unverified';
}
