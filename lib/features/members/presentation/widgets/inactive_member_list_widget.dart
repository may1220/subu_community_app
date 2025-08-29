import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:vshop/core/widget/empty_search_widget.dart';
import 'package:vshop/core/widget/error_widget.dart';
import 'package:vshop/features/members/presentation/cubit/member_list_cubit/inactive_member_cubit.dart';
import 'package:vshop/features/members/presentation/widgets/member_list_loading_widget.dart';
import 'package:vshop/features/members/presentation/widgets/member_list_widget.dart';

class InActiveMemberListPage extends StatelessWidget {
  const InActiveMemberListPage({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    RefreshController _refreshController =
        RefreshController(initialRefresh: false);

    void _onRefresh() async {
      context.read<InactiveMemberCubit>().onRefreshMemberList();

      // monitor network fetch
      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use refreshFailed()

      _refreshController.refreshCompleted();
    }

    void _onLoading() async {
      // monitor network fetch
      context.read<InactiveMemberCubit>().loadMoreMemberList();

      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use loadFailed(),if no data return,use LoadNodata()

      _refreshController.loadComplete();
    }

    return BlocBuilder<InactiveMemberCubit, InActiveMemberState>(
        builder: ((context, state) {
      switch (state.status) {
        case InActiveMemberStatus.initial:
          return const Center(
            child: Text("initial"),
          );
        case InActiveMemberStatus.loading:
          return const MemberListLoadingWidget();
        case InActiveMemberStatus.success:
          return MemberListWidget(
            refreshController: _refreshController,
            memberList: state.members,
            type: EmptyWidgetType.fetch,
            onRefresh: _onRefresh,
            onLoading: _onLoading,
          );

        case InActiveMemberStatus.searchSuccess:
          {
            return MemberListWidget(
              refreshController: _refreshController,
              memberList: state.searchMembers,
              type: EmptyWidgetType.search,
              onRefresh: _onRefresh,
              onLoading: _onLoading,
            );
          }
        case InActiveMemberStatus.failure:
          return FailureErrorWidget(failure: state.failure!);
      }
    }));
  }
}
