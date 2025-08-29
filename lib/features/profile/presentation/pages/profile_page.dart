import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/features/profile/presentation/widgets/profile_body_widget.dart';

import '../../../../injection/injection_container.dart';
import '../../../auth/presentation/cubit/forgot_pin/forgot_pin_cubit.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ForgotPinCubit>(),
      child: Scaffold(
        appBar: AppBar(title: Text(APP_PAGE.profile.toTitle)),
        body: ProfileBodyWidget(),
      ),
    );
  }
}
