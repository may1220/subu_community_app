import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/extension/extensions.dart';
import '../../../../core/utils/enum.dart';
import '../../../../core/utils/resources/app_pages.dart';
import '../../../../core/widget/error_snack_bar_widget.dart';
import '../../../../core/widget/space_divider.dart';
import '../../../../core/widget/theme_button.dart';
import '../../../../core/widget/vshop_appbar.dart';
import '../../../../core/widget/vshop_padding_container.dart';
import '../../../../core/widget/vshop_text_field.dart';
import '../../../../injection/injection_container.dart';
import '../../../../lang/locale_keys.g.dart';
import '../cubit/forgot_pin/forgot_pin_cubit.dart';

class CheckPhoneNoPage extends StatelessWidget {
  const CheckPhoneNoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ForgotPinCubit>(),
      child: const CheckPhoneNoBody(),
    );
  }
}

class CheckPhoneNoBody extends StatelessWidget {
  const CheckPhoneNoBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var controller = TextEditingController();
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

    return Scaffold(
        appBar: VShopAppBar(
            type: AppbarType.dialog,
            title: Text(APP_PAGE.forgotPin.toTitle,
                style: Theme.of(context).appBarTheme.titleTextStyle)),
        body: BlocConsumer<ForgotPinCubit, ForgotPinState>(
          listener: (context, state) {
            state.maybeWhen(
                loaded: (response) {
                  context.pushReplacement(APP_PAGE.forgotPin.toPath,
                      extra: response.relatedCsPhone);
                },
                error: (failure) {
                  showSnackBar(context, message: failure.message ?? 'Error');
                },
                orElse: () {});
          },
          builder: (context, state) {
            return Form(
              key: _formKey,
              child: VShopCustomPadding(
                child: Center(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    VerticalSpaceDivider(16),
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
                      showLabel: false,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return LocaleKeys.login_form_enteryourphonenumber
                              .tr();
                        }
                        return null;
                      },
                      type: TextFieldType.fill,
                      controller: controller,
                      name: '09-XXX-XXX-XXX',
                      keyboardType: TextInputType.phone,
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Expanded(
                          child: VShopThemeButton(
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                context
                                    .read<ForgotPinCubit>()
                                    .forgotPin(controller.text);
                              }
                            },
                            name: LocaleKeys.general_confirm.tr(),
                          ),
                        ),
                      ],
                    ),
                  ],
                )),
              ),
            );
          },
        ));
  }
}
