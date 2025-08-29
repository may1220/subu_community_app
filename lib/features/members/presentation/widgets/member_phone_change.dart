import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/space_divider.dart';
import 'package:vshop/core/widget/theme_button.dart';
import 'package:vshop/core/widget/vshop_constrained_box.dart';
import 'package:vshop/core/widget/vshop_padding_container.dart';
import 'package:vshop/core/widget/vshop_text_field.dart';
import 'package:vshop/features/members/data/models/request_model/member_change_phone_request.dart';
import 'package:vshop/features/members/presentation/cubit/member_change_phone_cubit.dart';
import '../../../../core/widget/confirm_pin_dialog.dart';
import '../../../../core/widget/vshop_appbar.dart';
import '../../../../injection/injection_container.dart';
import '../../../../lang/locale_keys.g.dart';

class MemberChangePhonePage extends StatelessWidget {
  final String memberId;
  const MemberChangePhonePage({required this.memberId, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<MemberChangePhoneCubit>(),
      child: Scaffold(
        appBar: VShopAppBar(
          backgroundColor: Theme.of(context).colorScheme.background,
          title: Text(APP_PAGE.memberChangePhone.toTitle,
              style: context.headline6),
          type: AppbarType.dialog,
        ),
        body: MemberChangePhoneBody(
          memberId: memberId,
        ),
      ),
    );
  }
}

class MemberChangePhoneBody extends StatelessWidget {
  final String memberId;

  const MemberChangePhoneBody({super.key, required this.memberId});

  @override
  Widget build(BuildContext context) {
    var phoneController = TextEditingController();
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    return BlocListener<MemberChangePhoneCubit, MemberChangePhoneState>(
      listener: (context, state) {
        switch (state.status) {
          case MemberChangePhoneStatus.initial:
            break;
          case MemberChangePhoneStatus.loading:
            break;
          case MemberChangePhoneStatus.success:
            {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  backgroundColor: AppColors.successColor,
                  content: Text(
                    "Change Phone is successful",
                    style:
                        TextStyle(color: Theme.of(context).colorScheme.onError),
                  )));
              Future.delayed(const Duration(seconds: 2));
              context.pop();
              break;
            }
          case MemberChangePhoneStatus.failure:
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
        child: VShopConstrainedBox(
            child: VShopCustomPadding(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                VerticalSpaceDivider(32),
                Text(
                  'Enter New Phone Number',
                  style: context.bodyLarge,
                ),
                VerticalSpaceDivider(16),
                VShopTextFormField(
                    inputFormatters: [
                      FilteringTextInputFormatter.deny(RegExp(r'^[1-9]+')),
                      FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                    ],
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return LocaleKeys.login_form_enteryourphonenumber.tr();
                      } else if (!RegExp(r'^09\d{7,}$').hasMatch(value)) {
                        return 'Please enter a valid phone';
                      }
                      return null;
                    },
                    showLabel: false,
                    controller: phoneController,
                    name: '09XXXXXXXXX',
                    keyboardType: TextInputType.phone),
                const Spacer(),
                VShopThemeButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      var pin = await Navigator.push(
                          context,
                          MaterialPageRoute(
                              fullscreenDialog: true,
                              builder: ((context) {
                                return const ConfirmPINDialog(
                                  title:
                                      'Type Menmber\'s Old PIN Code to change phone number',
                                );
                              })));

                      if (pin != null) {
                        if (!context.mounted) {
                          return;
                        }

                        context
                            .read<MemberChangePhoneCubit>()
                            .changeMemberPhone(
                                MemberChangePhoneRequest(
                                    memberId: memberId,
                                    phoneNo: phoneController.text,
                                    memberPin: pin),
                                memberId);
                      }
                    }
                  },
                  name: LocaleKeys.general_confirm.tr(),
                ),
                VerticalSpaceDivider(AppPadding.p16),
              ]),
        )),
      ),
    );
  }
}
