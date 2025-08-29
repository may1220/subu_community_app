import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vshop/features/members/presentation/widgets/member_list_with_two_tabs.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/features/members/presentation/cubit/member_list_cubit/inactive_member_cubit.dart';
import 'package:vshop/features/members/presentation/cubit/member_list_cubit/members_cubit.dart';
import 'package:vshop/features/members/presentation/cubit/member_list_cubit/unverfied_member_cubit.dart';
import 'package:vshop/features/members/presentation/widgets/member_list_with_three_tabs.dart';

class MemberListPage extends StatelessWidget {
  final int unverifiedCount;
  const MemberListPage({super.key, required this.unverifiedCount});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<MembersCubit>()..getMemberList(),
        ),
        BlocProvider(
          create: (context) => getIt<UnverfiedMemberCubit>()..getMemberList(),
        ),
        BlocProvider(
          create: (context) => getIt<InactiveMemberCubit>()..getMemberList(),
        ),
      ],
      child: Scaffold(
        body: unverifiedCount == 0
            ? const MemberListWithTwoTabs()
            : const MemberListWithThreeTabs(),
      ),
    );
  }
}
