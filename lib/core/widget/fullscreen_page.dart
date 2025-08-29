import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/vshop_appbar.dart';
import 'package:vshop/core/widget/space_divider.dart';
import 'package:vshop/lang/locale_keys.g.dart';

class FullScreenDialogData {
  final String title;
  final String body;
  final DialogType type;

  FullScreenDialogData(
      {required this.title, required this.body, required this.type});
}

class FullScreenDialogPage extends StatelessWidget {
  final FullScreenDialogData data;
  const FullScreenDialogPage({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: VShopAppBar(
        title: Text(
            data.type == DialogType.success
                ? LocaleKeys.success_title.tr()
                : LocaleKeys.fail_title.tr(),
            style: context.theme.appBarTheme.titleTextStyle),
        type: AppbarType.dialog,
        backgroundColor: Theme.of(context).colorScheme.background,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Expanded(child: SizedBox()),
                    Column(
                      children: [
                        data.type == DialogType.error
                            ? Icon(
                                Icons.error,
                                size: 100,
                                color: Theme.of(context).colorScheme.error,
                              )
                            : const Icon(
                                Icons.check_circle,
                                size: 100,
                                color: AppColors.successColor,
                              ),
                        VerticalSpaceDivider(32),
                        Text(
                          data.title,
                          style: context.headlineSmall,
                          textAlign: TextAlign.center,
                        ),
                        VerticalSpaceDivider(32),
                        Text(
                          data.body,
                          style: context.bodyLarge,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                    const Expanded(child: SizedBox()),
                    VerticalSpaceDivider(20),
                    const Expanded(child: SizedBox()),
                  ],
                ),
              ),
              // VShopThemeButton(
              //     width: double.infinity, onPressed: () {}, name: "Retry")
            ],
          ),
        ),
      ),
    );
  }
}
