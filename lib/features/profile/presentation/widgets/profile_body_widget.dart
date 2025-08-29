import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:vshop/core/widget/error_snack_bar_widget.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/app/presentation/cubit/theme_cubit.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';
import 'package:vshop/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:vshop/lang/locale_keys.g.dart';

import '../../../auth/presentation/cubit/forgot_pin/forgot_pin_cubit.dart';

class ProfileBodyWidget extends StatelessWidget {
  const ProfileBodyWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var box = Hive.box<AuthResponse>("login_user");
    var authUser = box.get("auth_user");

    return SingleChildScrollView(
      child: Center(
        child: Column(
          children: [
            VerticalSpaceDivider(12),
            Text(
              context.isEn ? authUser?.enName ?? '' : authUser?.mmName ?? '',
              style: context.vshop20,
              overflow: TextOverflow.ellipsis,
            ),
            VerticalSpaceDivider(8),
            Text(
              context.isEn
                  ? authUser?.username ?? ''
                  : authUser?.username ?? '',
              style: context.bodyMedium,
            ),
            VerticalSpaceDivider(32),
            ListTile(
              onTap: () async {
                context.push(APP_PAGE.changePin.toPath, extra: false);
              },
              title: Text(
                LocaleKeys.changepin_changepin.tr(),
                style: context.bodyMedium,
              ),
              trailing: const Icon(Icons.navigate_next_outlined),
            ),
            BlocListener<ForgotPinCubit, ForgotPinState>(
              listener: (context, state) {
                state.maybeWhen(
                    loading: () =>
                        showLoadingDialog(context, 'Wait', 'Processing'),
                    loaded: (response) {
                      context.pop();
                      context.push(APP_PAGE.forgotPin.toPath,
                          extra: response.relatedCsPhone);
                    },
                    error: (failure) {
                      context.pop();

                      showSnackBar(context,
                          message: failure.message ?? 'Error');
                    },
                    orElse: () {});
              },
              child: ListTile(
                onTap: () {
                  //context.push(APP_PAGE.forgotPin.toPath);
                  context
                      .read<ForgotPinCubit>()
                      .forgotPin(authUser?.username ?? '');
                },
                title: Text(
                  LocaleKeys.forgotpin_forgotpin.tr(),
                  style: context.bodyMedium,
                ),
                trailing: const Icon(Icons.navigate_next_outlined),
              ),
            ),
            ListTile(
              title: Text(
                LocaleKeys.changelanguage_changelanguage.tr(),
                style: context.bodyMedium,
              ),
              trailing: Switch(
                  activeColor: Theme.of(context).colorScheme.primary,
                  value: context.isMY,
                  onChanged: ((value) async {
                    if (value) {
                      await context.setLocale(const Locale('my'));
                    } else {
                      await context.setLocale(const Locale('en'));
                    }
                  })),
            ),
            ListTile(
              title: Text(
                'Dark Mode',
                style: context.bodyMedium,
              ),
              trailing: Switch(
                  activeColor: Theme.of(context).colorScheme.primary,
                  value: context.read<ThemeCubit>().state == ThemeMode.dark,
                  onChanged: ((value) async {
                    if (value) {
                      context.read<ThemeCubit>().updateTheme(ThemeMode.dark);
                    } else {
                      context.read<ThemeCubit>().updateTheme(ThemeMode.light);
                    }
                  })),
            ),
            Divider(
              color: context.colorScheme.outline,
            ),
            ListTile(
              onTap: () {
                context.push(APP_PAGE.staticPage.toPath,
                    extra: 'Privacy Policy');
              },
              title: Text(
                LocaleKeys.privacypolicy_privacypolicy.tr(),
                style: context.bodyMedium,
              ),
              trailing: const Icon(Icons.navigate_next_outlined),
            ),
            ListTile(
              onTap: (() {
                context.push(APP_PAGE.staticPage.toPath,
                    extra: 'Terms & Conditions');
              }),
              title: Text(
                LocaleKeys.termsconditions_termsconditions.tr(),
                style: context.bodyMedium,
              ),
              trailing: const Icon(Icons.navigate_next_outlined),
            ),
            ListTile(
              onTap: (() {
                context.push(APP_PAGE.staticPage.toPath, extra: 'About Us');
              }),
              title: Text(
                LocaleKeys.aboutus_aboutus.tr(),
                style: context.bodyMedium,
              ),
              trailing: const Icon(Icons.navigate_next_outlined),
            ),
            Divider(
              color: context.colorScheme.outline,
            ),
            BlocListener<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state is AuthLoading) {
                  showLoadingDialog(context, 'Logout', 'Processing');
                }
                if (state is AuthSuccess) {
                  context.pop();
                }
                if (state is AuthError) {
                  context.pop();
                  showSnackBar(context,
                      message: state.failure.props.last.toString());
                }
              },
              child: ListTile(
                onTap: () {
                  showConfirmDialog(
                    context: context,
                    LocaleKeys.logout_logout.tr(),
                    LocaleKeys.logout_logout.tr(),
                    onPressedOK: () async {
                      context.pop();
                      context.read<AuthCubit>().logout();
                    },
                    onPressedCancel: () {
                      context.pop();
                    },
                  );
                },
                title: Text(
                  LocaleKeys.logout_logout.tr(),
                  style: context.bodyMedium,
                ),
              ),
            ),
            VerticalSpaceDivider(32),
            FutureBuilder(
                future: PackageInfo.fromPlatform(),
                builder: ((context, snapshot) {
                  if (snapshot.hasData) {
                    return Column(
                      children: [
                        Text(
                          "Version - ${snapshot.data!.version}-${snapshot.data!.buildNumber}",
                          style: context.labelLarge!.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withOpacity(0.5)),
                        ),
                      ],
                    );
                  }
                  return Container();
                })),
          ],
        ),
      ),
    );
  }
}
