import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/vshop_appbar.dart';
import 'package:vshop/core/widget/theme_button.dart';
import 'package:vshop/core/widget/vshop_text_field.dart';
import 'package:vshop/core/widget/vshop_padding_container.dart';

class IdManualRequestPage extends StatelessWidget {
  const IdManualRequestPage({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController();
    return Scaffold(
      appBar: VShopAppBar(
        title: Text("Type Member Id", style: context.headline6),
        type: AppbarType.dialog,
      ),
      body: Column(children: [
        Expanded(
          child: VShopCustomPadding(
            child: VShopTextFormField(
              controller: controller,
              showLabel: false,
              keyboardType: TextInputType.number,
              type: TextFieldType.outline,
              name: 'Type Member ID',
            ),
          ),
        ),
        VShopCustomPadding(
          child: Row(
            children: [
              Expanded(
                child: VShopThemeButton(
                    buttonType: ButtonType.fill,
                    onPressed: () {
                      if (controller.text.trim().isNotEmpty) {
                        // context.pushReplacement(APP_PAGE.memberProfile.toPath,
                        //     extra: controller.text.trim());

                        context.pushReplacementNamed(
                            APP_PAGE.memberProfile.toName,
                            queryParameters: {'id': controller.text.trim()});
                      }
                    },
                    name: 'Continue'),
              ),
            ],
          ),
        ),
      ]),
    );
  }
}
