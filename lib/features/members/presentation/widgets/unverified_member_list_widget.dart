import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:vshop/core/widget/empty_search_widget.dart';
import 'package:vshop/core/widget/error_widget.dart';
import 'package:vshop/features/members/presentation/cubit/member_list_cubit/unverfied_member_cubit.dart';
import 'package:vshop/features/members/presentation/widgets/member_list_widget.dart';

import 'widget.dart';

class UnverifiedMemberListPage extends StatelessWidget {
  const UnverifiedMemberListPage({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    RefreshController _refreshController =
        RefreshController(initialRefresh: false);

    void _onRefresh() async {
      context.read<UnverfiedMemberCubit>().onRefreshMemberList();

      // monitor network fetch
      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use refreshFailed()
      _refreshController.refreshCompleted();
    }

    void _onLoading() async {
      context.read<UnverfiedMemberCubit>().loadMoreMemberList();

      // monitor network fetch
      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use loadFailed(),if no data return,use LoadNodata()

      _refreshController.loadComplete();
    }

    var state = context.watch<UnverfiedMemberCubit>().state;
    switch (state.status) {
      case UnverifiedMemberStatus.loading:
        return const MemberListLoadingWidget();
      case UnverifiedMemberStatus.success:
        return MemberListWidget(
          refreshController: _refreshController,
          memberList: state.members,
          type: EmptyWidgetType.fetch,
          onRefresh: _onRefresh,
          onLoading: _onLoading,
        );

      case UnverifiedMemberStatus.failure:
        return FailureErrorWidget(failure: state.failure!);
      case UnverifiedMemberStatus.searchSuccess:
        {
          return MemberListWidget(
            refreshController: _refreshController,
            memberList: state.searchMembers,
            type: EmptyWidgetType.search,
            onRefresh: _onRefresh,
            onLoading: _onLoading,
          );
          // return SmartRefresher(
          //     enablePullDown: true,
          //     enablePullUp: true,
          //     onRefresh: _onRefresh,
          //     onLoading: _onLoading,
          //     controller: _refreshController,
          //     child: ((state.searchMembers != null) &&
          //             (state.searchMembers!.isNotEmpty))
          //         ? ListView.builder(
          //             physics: const NeverScrollableScrollPhysics(),
          //             itemCount: state.searchMembers!.length,
          //             itemBuilder: ((context, index) {
          //               return MemberItem(
          //                   memberData: state.searchMembers![index]);
          //             }))
          //         : const Center(
          //             child: EmptyWidget(
          //               type: EmptyWidgetType.search,
          //             ),
          //           ));
        }
      case UnverifiedMemberStatus.initial:
        return const Center(
          child: Text("initial"),
        );
    }
  }
}
