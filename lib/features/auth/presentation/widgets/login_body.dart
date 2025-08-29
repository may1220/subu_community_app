import 'package:app_settings/app_settings.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:pinput/pinput.dart';
import 'package:vshop/core/widget/error_alert_dialog.dart';
import 'package:vshop/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:vshop/lang/locale_keys.g.dart';
import '../../../../core/utils/util.dart';
import '../../../../core/widget/widget.dart';

class LoginBody extends StatefulWidget {
  const LoginBody({
    Key? key,
  }) : super(key: key);

  @override
  State<LoginBody> createState() => _LoginBodyState();
}

class _LoginBodyState extends State<LoginBody> {
  late TextEditingController textPinController;
  late TextEditingController phoneController;
  late FocusNode phoneFocusNode;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    textPinController = TextEditingController();
    phoneController = TextEditingController();
    phoneFocusNode = FocusNode();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    phoneFocusNode.dispose();
    phoneController.dispose();
    textPinController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget _buttonPanel = Column(
      children: [
        BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            if (state is AuthErrorWithAttemptExceeds) {
              return SizedBox(
                height: 50,
                child: Text(
                  '${state.duration} s',
                  style: context.titleLarge!
                      .toColor(color: context.colorScheme.error),
                ),
              );
            }
            return const SizedBox(
              height: 50,
            );
          },
        ),
        VerticalSpaceDivider(24),
        VShopThemeButton(
          height: 50,
          loading: (context.watch<AuthCubit>().state) is AuthLoading ||
              (context.watch<AuthCubit>().state) is AuthErrorWithAttemptExceeds,
          buttonType: ButtonType.fill,
          onPressed: () {
            FocusScope.of(context).unfocus();
            if (_formKey.currentState!.validate()) {
              context
                  .read<AuthCubit>()
                  .login(phoneController.text, textPinController.text);
            }
          },
          name: LocaleKeys.login_login.tr(),
        ),
        VerticalSpaceDivider(4),
        Row(
          children: [
            Expanded(
              child: VShopThemeButton(
                buttonType: ButtonType.text,
                onPressed: () async {
                  context.push(APP_PAGE.checkPhoneForForgotPin.toPath);
                },
                name: LocaleKeys.login_forgotpin.tr(),
              ),
            ),
          ],
        ),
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
    );
    Widget _inputPanel = Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              LocaleKeys.login_phonenumber.tr(),
              style: context.bodyLarge,
            ),
            VerticalSpaceDivider(8),
            VShopTextFormField(
              inputFormatters: [
                FilteringTextInputFormatter.deny(RegExp(r'^[1-9]+')),
                FilteringTextInputFormatter.allow(RegExp("[0-9]")),
              ],
              focusNode: phoneFocusNode,
              showLabel: false,
              validator: (value) {
                if (value!.isEmpty) {
                  return LocaleKeys.login_form_enteryourphonenumber.tr();
                }
                return null;
              },
              type: TextFieldType.fill,
              controller: phoneController,
              name: '09-XXX-XXX-XXX',
              keyboardType: TextInputType.phone,
            ),
          ],
        ),
        VerticalSpaceDivider(16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              LocaleKeys.login_pin.tr(),
              style: context.bodyLarge,
            ),
            VerticalSpaceDivider(8),
            VShopPinWidget(
              textInputAction: TextInputAction.done,
              textPinController: textPinController,
              validator: (value) {
                if (value!.length < 6) {
                  return LocaleKeys.login_form_enterpincode.tr();
                }
                return null;
              },
            ),
          ],
        ),
      ],
    );
    Widget _logo = SizedBox(
      height: 100,
      width: 100,
      child: Image.asset(ImageAssets.appLogo),
    );

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) async {
        if (state is AuthLoading) {}
        if (state is AuthSuccess) {
          resetTextField();

          if (state.authResponse!.isFirstLogin!) {
            context.push(APP_PAGE.changePin.toPath);
          } else {
            context.go(APP_PAGE.home.toPath);
          }
        }
        if (state is AuthError) {
          showServerErrorAlert(context, state.failure);
          // if (state.failure is ServerFailure) {}
          // showSnackBar(context, message: state.failure.props.last.toString());
          //resetTextField();
        }
      },
      child: Form(
        key: _formKey,
        child: VShopCustomPadding(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                VerticalSpaceDivider(60),
                _logo,
                VerticalSpaceDivider(60),
                _inputPanel,
                VerticalSpaceDivider(80),
                _buttonPanel,
              ],
            ),
          ),
        ),
      ),
    );
  }

  void resetTextField() {
    _formKey.currentState!.reset();

    textPinController.delete();
    textPinController.clear();
    phoneController.clear();
  }

  void focusTextField(FocusNode focusNode) {
    focusNode.requestFocus();
  }
}
