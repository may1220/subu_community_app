import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/empty_search_widget.dart';
import 'package:vshop/core/widget/error_widget.dart';
import 'package:vshop/features/members/presentation/cubit/member_list_cubit/members_cubit.dart';
import 'package:vshop/features/members/presentation/widgets/member_list_widget.dart';
import 'package:vshop/lang/locale_keys.g.dart';
import 'widget.dart';

class ActiveMemberListPage extends StatelessWidget {
  const ActiveMemberListPage({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    RefreshController _refreshController =
        RefreshController(initialRefresh: false);

    void _onRefresh() async {
      context.read<MembersCubit>().onRefreshMemberList(context);

      // monitor network fetch
      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use refreshFailed()

      _refreshController.refreshCompleted();
    }

    void _onLoading() async {
      // monitor network fetch
      context.read<MembersCubit>().loadMoreMemberList();

      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use loadFailed(),if no data return,use LoadNodata()

      _refreshController.loadComplete();
    }

    var state = context.watch<MembersCubit>().state;
    switch (state.status) {
      case MemberStatus.loading:
        return const MemberListLoadingWidget();
      case MemberStatus.success:
        return ActiveMemberListWidget(
          refreshController: _refreshController,
          state: state,
          type: EmptyWidgetType.search,
          onRefresh: _onRefresh,
          onLoading: _onLoading,
        );
      case MemberStatus.failure:
        return FailureErrorWidget(failure: state.failure!);

      case MemberStatus.searchSuccess:
        {
          return MemberListWidget(
            refreshController: _refreshController,
            memberList: state.searchMembers,
            type: EmptyWidgetType.search,
            onRefresh: _onRefresh,
            onLoading: _onLoading,
          );
        }
      case MemberStatus.initial:
        return const SizedBox();
    }
  }
}

class ActiveMemberListWidget extends StatelessWidget {
  const ActiveMemberListWidget({
    Key? key,
    this.onRefresh,
    this.onLoading,
    required this.state,
    required this.type,
    required this.refreshController,
  }) : super(key: key);

  final MembersState state;
  final RefreshController refreshController;
  final void Function()? onRefresh;
  final void Function()? onLoading;
  final EmptyWidgetType type;
  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
      enablePullDown: true,
      enablePullUp: true,
      onRefresh: onRefresh,
      onLoading: onLoading,
      controller: refreshController,
      child: ((state.managers == null || state.managers!.isEmpty) &&
              (state.members == null || state.members!.isEmpty))
          ? const Center(child: EmptyWidget())
          : ListView(
              children: [
                (state.managers == null || state.managers!.isEmpty)
                    ? const SizedBox()
                    : ExpansionTile(
                        initiallyExpanded: true,
                        title: Text(
                          LocaleKeys.memberlist_management.tr(),
                          style: context.titleSmall!
                              .copyWith(fontWeight: FontWeightManager.bold),
                        ),
                        //leading: Text('${state.managers!.length}'),
                        childrenPadding:
                            const EdgeInsets.symmetric(vertical: 8),
                        children: state.managers == null
                            ? [const EmptyWidget()]
                            : state.managers!.isEmpty
                                ? [const EmptyWidget()]
                                : state.managers!
                                    .map((e) => MemberItem(
                                          memberData: e,
                                        ))
                                    .toList()),
                (state.members == null || state.members!.isEmpty)
                    ? const SizedBox()
                    : ExpansionTile(
                        initiallyExpanded: true,
                        title: Text(
                          LocaleKeys.memberlist_members.tr(),
                          style: context.titleSmall!
                              .copyWith(fontWeight: FontWeightManager.bold),
                        ),
                        //leading: Text('${state.members!.length}'),
                        childrenPadding:
                            const EdgeInsets.symmetric(vertical: 12),
                        children: state.members == null
                            ? [const EmptyWidget()]
                            : state.members!.isEmpty
                                ? [const EmptyWidget()]
                                : state.members!
                                    .map((e) => MemberItem(
                                          memberData: e,
                                        ))
                                    .toList()),
              ],
            ),
    );
  }
}
