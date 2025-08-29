import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/auth/presentation/cubit/change_pin_cubit.dart';
import 'package:vshop/features/auth/presentation/widgets/chanage_pin_body.dart';

class ChangePINPage extends StatelessWidget {
  const ChangePINPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ChangePinCubit>(),
      child: Scaffold(
        appBar: VShopAppBar(
          backgroundColor: Theme.of(context).colorScheme.background,
          title: Text(APP_PAGE.changePin.toTitle,
              style: Theme.of(context).appBarTheme.titleTextStyle),
          type: AppbarType.dialog,
        ),
        body: const VShopConstrainedBox(child: ChangePINBodyWidget()),
      ),
    );
  }
}
