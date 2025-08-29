import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/members/data/models/request_model/member_request.dart';
import 'package:vshop/features/members/domain/entities/member_list.dart';
import 'package:vshop/features/members/domain/usecases/member_usecase.dart';
import 'package:vshop/features/members/presentation/cubit/member_list_cubit/members_cubit.dart';

part 'unverfied_member_state.dart';

@injectable
class UnverfiedMemberCubit extends Cubit<UnverfiedMemberState> {
  final MemberUsecase memberUsecase;

  UnverfiedMemberCubit(this.memberUsecase)
      : super(
            const UnverfiedMemberState(status: UnverifiedMemberStatus.initial));

  int pageSize = 10;
  Future<void> onRefreshMemberList() async {
    //emit(state.copyWith(status: UnverifiedMemberStatus.loading));

    getMemberList();
  }

  Future<void> getMemberList({BuildContext? context}) async {
    // if (state.status == UnverifiedMemberStatus.initial) {
    //   emit(state.copyWith(status: UnverifiedMemberStatus.loading));
    // }
    emit(state.copyWith(status: UnverifiedMemberStatus.loading));

    var activeMember = MemberRequest(
        status: MemberTab.unverified, pageNo: 1, pageSize: pageSize);
    var result = await memberUsecase.getMemberList(activeMember);
    result.fold(
        (l) => emit(
            state.copyWith(status: UnverifiedMemberStatus.failure, failure: l)),
        ((r) {
      emit(UnverfiedMemberState(
          hasReachedMax: r.payload!.metadata!.totalPages ==
              r.payload!.metadata!.currentPage,
          status: UnverifiedMemberStatus.success,
          currentPage: r.payload!.metadata == null
              ? null
              : r.payload!.metadata!.currentPage!,
          members: r.payload!.data));
    }));
  }

  Future<void> loadMoreMemberList() async {
    if (state.hasReachedMax ?? false) return;

    var activeMember = MemberRequest(
        pageNo: (state.currentPage ?? 1) + 1,
        pageSize: pageSize,
        status: MemberTab.unverified);

    var result = await memberUsecase.getMemberList(activeMember);
    result.fold(
        (l) => emit(
            state.copyWith(status: UnverifiedMemberStatus.failure, failure: l)),
        ((r) {
      emit(state.copyWith(
          hasReachedMax: r.payload!.metadata!.totalPages ==
              r.payload!.metadata!.currentPage,
          status: UnverifiedMemberStatus.success,
          currentPage: r.payload!.data.isNotEmpty
              ? (r.payload!.metadata == null
                  ? null
                  : r.payload!.metadata!.currentPage!)
              : state.currentPage,
          membersList:
              state.members == null ? r.payload!.data : List.of(state.members!)
                ..addAll(r.payload!.data)));
    }));
  }

  Future<void> searchMemberList(String searchTearm) async {
    emit(state.copyWith(status: UnverifiedMemberStatus.loading));

    var request =
        MemberRequest(status: MemberTab.unverified, searchTerm: searchTearm);

    var result = await memberUsecase.searchMemberList(request);
    result.fold(
        (l) => emit(
            state.copyWith(status: UnverifiedMemberStatus.failure, failure: l)),
        (r) => emit(state.copyWith(
            status: UnverifiedMemberStatus.searchSuccess,
            searchMembersList: r.payload!.data)));
  }

  void clearSearch() {
    emit(state.copyWith(
        status: UnverifiedMemberStatus.success, membersList: state.members));
  }
}
