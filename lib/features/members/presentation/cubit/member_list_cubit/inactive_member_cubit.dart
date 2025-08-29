import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/members/data/models/request_model/member_request.dart';
import 'package:vshop/features/members/domain/entities/member_list.dart';
import 'package:vshop/features/members/domain/usecases/member_usecase.dart';

import 'members_cubit.dart';

part 'inactive_member_state.dart';

@injectable
class InactiveMemberCubit extends Cubit<InActiveMemberState> {
  final MemberUsecase memberUsecase;

  InactiveMemberCubit(this.memberUsecase)
      : super(const InActiveMemberState(status: InActiveMemberStatus.initial));

  int pageSize = 10;

  Future<void> onRefreshMemberList() async {
    // emit(state.copyWith(status: InActiveMemberStatus.loading));
    getMemberList();
  }

  Future<void> getMemberList() async {
    // if (state.status == InActiveMemberStatus.initial) {
    //   emit(state.copyWith(status: InActiveMemberStatus.loading));
    // }
    emit(state.copyWith(status: InActiveMemberStatus.loading));

    MemberRequest requestParam = MemberRequest(
        status: MemberTab.inactive, pageNo: 1, pageSize: pageSize);
    var result = await memberUsecase.getMemberList(requestParam);
    result.fold(
        (l) => emit(
            state.copyWith(status: InActiveMemberStatus.failure, failure: l)),
        ((r) {
      emit(InActiveMemberState(
          status: InActiveMemberStatus.success,
          hasReachedMax: r.payload!.metadata!.totalPages ==
              r.payload!.metadata!.currentPage,
          currentPage: r.payload!.metadata == null
              ? null
              : r.payload!.metadata!.currentPage!,
          members: r.payload!.data));
    }));
  }

  Future<void> loadMoreMemberList() async {
    if (state.hasReachedMax ?? false) return;

    MemberRequest requestParam = MemberRequest(
        pageNo: (state.currentPage ?? 1) + 1,
        pageSize: pageSize,
        status: MemberTab.inactive);

    var result = await memberUsecase.getMemberList(requestParam);
    result.fold(
        (l) => emit(
            state.copyWith(status: InActiveMemberStatus.failure, failure: l)),
        ((r) => emit(state.copyWith(
            status: InActiveMemberStatus.success,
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
    MemberRequest requestParam =
        MemberRequest(status: MemberTab.inactive, searchTerm: searchTearm);

    var result = await memberUsecase.searchMemberList(requestParam);
    result.fold(
        (l) => emit(
            state.copyWith(status: InActiveMemberStatus.failure, failure: l)),
        (r) => emit(state.copyWith(
            status: InActiveMemberStatus.searchSuccess,
            searchMembersList: r.payload!.data)));
  }

  void clearSearch() {
    emit(state.copyWith(
        status: InActiveMemberStatus.success, membersList: state.members));
  }
}
