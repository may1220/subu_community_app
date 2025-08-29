import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/core/utils/util.dart';

import '../../../auth/presentation/cubit/forgot_pin/forgot_pin_cubit.dart';
import '../cubit/profile_upload/profile_upload_cubit.dart';
import '../widgets/member_profile_body.dart';

class MemberProfilePage extends StatelessWidget {
  final String memberId;
  const MemberProfilePage({required this.memberId, super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<ProfileUploadCubit>(),
        ),
        BlocProvider(
          create: (context) => getIt<ForgotPinCubit>(),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: Text(APP_PAGE.memberProfile.toTitle),
          backgroundColor: context.colorScheme.secondary,
        ),
        body: MemberProfileBodyWidget(memberId: memberId),
      ),
    );
  }
}
