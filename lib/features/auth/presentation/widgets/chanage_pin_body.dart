import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/error_snack_bar_widget.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/auth/presentation/cubit/change_pin_cubit.dart';
import 'package:vshop/lang/locale_keys.g.dart';

class ChangePINBodyWidget extends StatefulWidget {
  const ChangePINBodyWidget({
    Key? key,
  }) : super(key: key);

  @override
  State<ChangePINBodyWidget> createState() => _ChangePINBodyWidgetState();
}

class _ChangePINBodyWidgetState extends State<ChangePINBodyWidget> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController oldPinController = TextEditingController();
  TextEditingController newPinController = TextEditingController();
  TextEditingController confirmPin = TextEditingController();
  FocusNode oldPinFocusNode = FocusNode();
  FocusNode newPinFocusNode = FocusNode();
  FocusNode confirmPinFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return BlocListener<ChangePinCubit, ChangePinState>(
      listener: (context, state) {
        if (state is ChangePinLoading) {}
        if (state is ChangePinSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: AppColors.successColor,
              content: Text(
                "Change Password is successful",
                style: TextStyle(color: Theme.of(context).colorScheme.onError),
              )));
          context.go(APP_PAGE.login.toPath);
        }
        if (state is ChangePinError) {
          showSnackBar(context, message: state.failure.props.last.toString());
        }
      },
      child: Form(
        key: _formKey,
        child: VShopCustomPadding(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        VerticalSpaceDivider(32),
                        Text(
                          LocaleKeys.changepin_typeyourcurrentpin.tr(),
                          style: context.bodyLarge,
                        ),
                        VerticalSpaceDivider(16),
                        VShopPinWidget(
                          focusNode: oldPinFocusNode,
                          textInputAction: TextInputAction.next,
                          onCompleted: (value) {
                            FocusScope.of(context)
                                .requestFocus(newPinFocusNode);
                          },
                          textPinController: oldPinController,
                          validator: (value) {
                            if (value!.length < 6) {
                              return 'Enter Pin Code';
                            }
                            return null;
                          },
                        ),
                        VerticalSpaceDivider(60),
                        Text(
                          LocaleKeys.changepin_typenewpin.tr(),
                          style: context.bodyLarge,
                        ),
                        VerticalSpaceDivider(16),
                        VShopPinWidget(
                          textInputAction: TextInputAction.next,
                          focusNode: newPinFocusNode,
                          textPinController: newPinController,
                          onCompleted: (value) {
                            FocusScope.of(context)
                                .requestFocus(confirmPinFocusNode);
                          },
                          validator: (value) {
                            if (value!.length < 6) {
                              return 'Enter Pin Code';
                            }
                            return null;
                          },
                        ),
                        VerticalSpaceDivider(60),
                        Text(
                          LocaleKeys.changepin_typeconfirmpin.tr(),
                          style: context.bodyLarge,
                        ),
                        VerticalSpaceDivider(16),
                        VShopPinWidget(
                          focusNode: confirmPinFocusNode,
                          textPinController: confirmPin,
                          onCompleted: (value) {
                            FocusScope.of(context).unfocus();
                          },
                          validator: (value) {
                            if (value!.length < 6) {
                              return 'Enter Pin Code';
                            } else if (value != newPinController.text) {
                              return 'Confirm PIN does not match';
                            }
                            return null;
                          },
                        ),
                        VerticalSpaceDivider(60),
                      ]),
                ),
              ),
              VShopThemeButton(
                height: 54,
                loading:
                    (context.watch<ChangePinCubit>().state) is ChangePinLoading,
                buttonType: ButtonType.fill,
                onPressed: () {
                  FocusScope.of(context).unfocus();
                  if (_formKey.currentState!.validate()) {
                    context.read<ChangePinCubit>().changePIN(
                        oldPinController.text, newPinController.text);
                  }
                },
                name: LocaleKeys.changepin_changepin.tr(),
              ),
              VerticalSpaceDivider(16),
            ],
          ),
        ),
      ),
    );
  }
}
