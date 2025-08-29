import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/lang/locale_keys.g.dart';

class ConfirmPINDialog extends StatefulWidget {
  final String title;
  const ConfirmPINDialog({Key? key, required this.title}) : super(key: key);

  @override
  State<ConfirmPINDialog> createState() => _ConfirmPINDialogState();
}

class _ConfirmPINDialogState extends State<ConfirmPINDialog> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController confirmPin = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: VShopAppBar(
        backgroundColor: Theme.of(context).colorScheme.background,
        title: Text(LocaleKeys.confirmwithpin_title.tr(),
            style: context.theme.appBarTheme.titleTextStyle),
        type: AppbarType.dialog,
      ),
      body: VShopConstrainedBox(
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
                          VerticalSpaceDivider(60),
                          Center(
                            child: Text(
                              widget.title,
                              style: context.bodyLarge,
                              textAlign: TextAlign.center,
                            ),
                          ),
                          VerticalSpaceDivider(28),
                          VShopPinWidget(
                            textPinController: confirmPin,
                            validator: (value) {
                              if (value!.length < 6) {
                                return 'Enter Pin Code';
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
                  buttonType: ButtonType.fill,
                  onPressed: () {
                    FocusScope.of(context).unfocus();
                    if (_formKey.currentState!.validate()) {
                      Navigator.pop(context, confirmPin.text);
                    }
                  },
                  name: LocaleKeys.general_confirm.tr(),
                ),
                VerticalSpaceDivider(16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
