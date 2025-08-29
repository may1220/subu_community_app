import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/theme_button.dart';
import 'package:vshop/core/widget/version_update_dialog.dart';
import 'package:vshop/features/app/domain/usecases/app_usecase.dart';
import 'package:vshop/features/app/presentation/cubit/app_cubit.dart';
import 'package:vshop/features/auth/presentation/cubit/user_token_cubit.dart';
import 'package:vshop/flavors.dart';

import '../../../../core/utils/access_function.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  late AppUsecase usecase;
  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<UserTokenCubit, UserTokenState>(
          listener: (context, state) async {
            switch (state.status) {
              case UserTokenStatus.initial:
                break;
              case UserTokenStatus.loading:
                break;
              case UserTokenStatus.authenticate:
                context.go(APP_PAGE.home.toPath);
                break;
              case UserTokenStatus.unauthenticate:
                context.go(APP_PAGE.login.toPath);
                break;
            }
          },
        ),
        BlocListener<AppCubit, AppState>(
          listener: (context, state) {
            switch (state.status) {
              case AppStateStatus.initial:
                break;
              case AppStateStatus.loading:
                break;
              case AppStateStatus.showUpdate:
                {
                  showUpdateDialog(context, state.versionUpdate,
                      onClickPlaystore: () {
                    var fileLink = state.versionUpdate?.storeLink;
                    launchUrlString(fileLink ?? '');
                  }, onOkClickDirect: () {
                    var fileLink = state.versionUpdate!.directLink;
                    launchUrlString(fileLink ?? '');
                  }, onCancelClick: () {
                    context.pop();
                    context.read<UserTokenCubit>().isUserAuthenticate();
                  });
                  break;
                }

              case AppStateStatus.noUpdate:
                context.read<UserTokenCubit>().isUserAuthenticate();
                break;

              case AppStateStatus.error:
                showDialog(
                  barrierDismissible: false,
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text('${state.failure?.props.first}'),
                      content: Text('${state.failure?.props.last}'),
                      actions: [
                        VShopThemeButton(
                            onPressed: () {
                              context.pop();
                              context.read<AppCubit>().appStart();
                            },
                            name: 'Try Again')
                      ],
                    );
                  },
                );

                break;
            }
          },
        ),
      ],
      child: Scaffold(
        body: Center(
            child: Stack(
          children: [
            Image.asset(ImageAssets.splash),
          ],
        )),
      ),
    );
  }

  Future<void> getToken() async {
    try {
      String? deviceToken = await FirebaseMessaging.instance
          .getToken(vapidKey: F.fcmWebToken)
          .onError((error, stackTrace) {
        debugPrint('firebase error $error');
        return null;
      });
      debugPrint('FCM TOKEN=>$deviceToken');
    } on Exception catch (e) {
      debugPrint('$e');
    }
  }

  @override
  void initState() {
    getToken();
    super.initState();
    if (kIsWeb) {
      context.read<UserTokenCubit>().isUserAuthenticate();
    }
  }
}
