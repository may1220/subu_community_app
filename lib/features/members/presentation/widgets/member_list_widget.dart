import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:vshop/core/widget/empty_search_widget.dart';

import '../../domain/entities/member_list.dart';
import 'widget.dart';

class MemberListWidget extends StatelessWidget {
  const MemberListWidget(
      {Key? key,
      this.onRefresh,
      this.onLoading,
      this.memberList,
      required this.refreshController,
      this.type})
      : super(key: key);

  final RefreshController refreshController;
  final List<MemberData>? memberList;
  final void Function()? onRefresh;
  final void Function()? onLoading;
  final EmptyWidgetType? type;

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
        enablePullDown: true,
        enablePullUp: true,
        onRefresh: onRefresh,
        onLoading: onLoading,
        controller: refreshController,
        child: (memberList != null && memberList!.isNotEmpty)
            ? ListView.builder(
                itemCount: memberList!.length,
                itemBuilder: ((context, index) {
                  return MemberItem(memberData: memberList![index]);
                }))
            : EmptyWidget(
                type: type,
              ));
  }
}
