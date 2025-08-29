import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/members/data/models/request_model/member_pin_request.dart';
import 'package:vshop/features/members/presentation/cubit/member_change_pin_cubit.dart';
import 'package:vshop/lang/locale_keys.g.dart';

class MemberChangePINPage extends StatelessWidget {
  final String memberId;
  const MemberChangePINPage({required this.memberId, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<MemberChangePinCubit>(),
      child: Scaffold(
        appBar: VShopAppBar(
          backgroundColor: Theme.of(context).colorScheme.background,
          title: Text(APP_PAGE.changePin.toTitle, style: context.headline6),
          type: AppbarType.dialog,
        ),
        body:
            VShopConstrainedBox(child: MemberChangePinBody(memberId: memberId)),
      ),
    );
  }
}

class MemberChangePinBody extends StatefulWidget {
  final String memberId;
  const MemberChangePinBody({
    required this.memberId,
    Key? key,
  }) : super(key: key);

  @override
  State<MemberChangePinBody> createState() => _MemberChangePinBodyState();
}

class _MemberChangePinBodyState extends State<MemberChangePinBody> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController oldPinController = TextEditingController();
  TextEditingController newPinController = TextEditingController();
  TextEditingController confirmPin = TextEditingController();
  FocusNode oldPinFocusNode = FocusNode();
  FocusNode newPinFocusNode = FocusNode();
  FocusNode confirmPinFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return BlocListener<MemberChangePinCubit, MemberChangePinState>(
      listener: (context, state) {
        switch (state.status) {
          case MemberChangePINStatus.initial:
            break;
          case MemberChangePINStatus.loading:
            break;
          case MemberChangePINStatus.success:
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                backgroundColor: AppColors.successColor,
                content: Text(
                  "Change Password is successful",
                  style:
                      TextStyle(color: Theme.of(context).colorScheme.onError),
                )));
            Future.delayed(const Duration(seconds: 2));
            context.pop();
            break;
          case MemberChangePINStatus.failure:
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                backgroundColor: Theme.of(context).colorScheme.error,
                content: Text(
                  state.failure!.props.last.toString(),
                  style:
                      TextStyle(color: Theme.of(context).colorScheme.onError),
                )));
            break;
        }
      },
      child: Form(
        key: _formKey,
        child: Padding(
          padding:
              EdgeInsets.symmetric(horizontal: AppPadding.horizontalPadding),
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
                          textPinController: oldPinController,
                          focusNode: oldPinFocusNode,
                          textInputAction: TextInputAction.next,
                          onCompleted: (value) {
                            FocusScope.of(context)
                                .requestFocus(newPinFocusNode);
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
                loading: (context.watch<MemberChangePinCubit>().state.status ==
                    MemberChangePINStatus.loading),
                buttonType: ButtonType.fill,
                onPressed: () {
                  FocusScope.of(context).unfocus();
                  if (_formKey.currentState!.validate()) {
                    context.read<MemberChangePinCubit>().changeMemberPIN(
                        MemberChangePINRequest(
                            oldPinController.text, newPinController.text),
                        widget.memberId);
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
