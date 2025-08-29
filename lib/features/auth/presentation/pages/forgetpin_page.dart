import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:vshop/core/utils/access_function.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/lang/locale_keys.g.dart';
import '../../../../core/widget/widget.dart';

class ForgetPinPage extends StatelessWidget {
  const ForgetPinPage({super.key, required this.phoneNumber});
  final String phoneNumber;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: VShopAppBar(
          type: AppbarType.dialog,
          backgroundColor: Theme.of(context).colorScheme.secondary,
          title: Text(APP_PAGE.forgotPin.toTitle,
              style: Theme.of(context).appBarTheme.titleTextStyle)),
      body: SafeArea(
        child: Column(
          children: [
            Flexible(
              flex: 2,
              child: Stack(
                children: [
                  Container(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  Center(
                    child: SizedBox(
                        height: 150, child: Image.asset(ImageAssets.forgotPin)),
                  ),
                ],
              ),
            ),
            Flexible(
              flex: 3,
              child: VShopConstrainedBox(
                child: Column(
                  children: [
                    Expanded(
                      child: VShopCustomPadding(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              LocaleKeys.forgotpin_callHotline.tr(),
                              style: context.bodyLarge,
                              textAlign: TextAlign.center,
                            ),
                            Text(
                              LocaleKeys.forgotpin_callTime.tr(),
                              style: context.bodyLarge,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                    VShopCustomPadding(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () async {
                                  await makePhoneCall(phoneNumber);
                                },
                                onDoubleTap: () async {
                                  await makePhoneCall(phoneNumber);
                                },
                                child: Container(
                                  height: 50,
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: context.colorScheme.primary,
                                      borderRadius: BorderRadius.circular(50)),
                                  child: Center(
                                    child: Text(
                                      LocaleKeys.general_callhotline.tr(),
                                      style: context.titleMedium!.copyWith(
                                          color: context.colorScheme.onPrimary),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
