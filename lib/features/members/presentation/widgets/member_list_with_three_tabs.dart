import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/members/presentation/cubit/member_list_cubit/inactive_member_cubit.dart';
import 'package:vshop/features/members/presentation/cubit/member_list_cubit/members_cubit.dart';
import 'package:vshop/features/members/presentation/cubit/member_list_cubit/unverfied_member_cubit.dart';
import 'package:vshop/lang/locale_keys.g.dart';
import 'widget.dart';

class MemberListWithThreeTabs extends StatelessWidget {
  const MemberListWithThreeTabs({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var searchController = TextEditingController();
    var memberCubit = context.read<MembersCubit>().state.status;
    var unverifiedMemberCubit =
        context.read<UnverfiedMemberCubit>().state.status;
    var inactiveMemberCubit = context.read<InactiveMemberCubit>().state.status;

    return DefaultTabController(
      initialIndex: 0,
      length: 3,
      child: Builder(builder: (context) {
        final TabController? tabController = DefaultTabController.of(context);

        return Scaffold(
          appBar: AppBar(
            title: Text(APP_PAGE.members.toTitle),
            bottom: PreferredSize(
                preferredSize: Size(MediaQuery.of(context).size.width, 110),
                child: Column(
                  children: [
                    VShopCustomPadding(
                      child: VShopSearchForm(
                        hintText: LocaleKeys.general_search.tr(),
                        withQr: true,
                        controller: searchController,
                        onQRButtonClick: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  fullscreenDialog: true,
                                  builder: (_) {
                                    return const QRScannerPage(
                                        pushFromSearch: true);
                                  })).then((value) {
                            if (value != null) {
                              searchController.text = value;
                              onSubmitted(tabController, context, value);
                            }
                          });
                        },
                        onClearText: () {
                          clearSearch(tabController, context);
                        },
                        onFieldSubmitted: (value) {
                          onSubmitted(tabController, context, value);
                        },
                      ),
                    ),
                    TabBar(
                      onTap: ((index) {}),
                      tabs: [
                        Tab(
                          child: Text(
                            LocaleKeys.memberlist_unverifiedtab.tr(),
                            style: context.bodySmall,
                          ),
                        ),
                        Tab(
                          child: Text(
                            LocaleKeys.memberlist_activetab.tr(),
                            style: context.bodySmall,
                          ),
                        ),
                        Tab(
                          child: Text(
                            LocaleKeys.memberlist_inactivetab.tr(),
                            style: context.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ],
                )),
          ),
          body: const TabBarView(children: [
            UnverifiedMemberListPage(),
            ActiveMemberListPage(),
            InActiveMemberListPage(),
          ]),
        );
      }),
    );
  }

  void clearSearch(TabController? tabController, BuildContext context) {
    context.read<UnverfiedMemberCubit>().clearSearch();
    context.read<MembersCubit>().clearSearch();
    context.read<InactiveMemberCubit>().clearSearch();
  }

  void onSubmitted(
      TabController? tabController, BuildContext context, String value) {
    context.read<UnverfiedMemberCubit>().searchMemberList(value);

    context.read<MembersCubit>().searchMemberList(value);

    context.read<InactiveMemberCubit>().searchMemberList(value);
  }
}
