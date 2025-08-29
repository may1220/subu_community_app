import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/lang/locale_keys.g.dart';

void showConfirmDialog(String title, String content,
    {Function()? onPressedOK,
    Function()? onPressedCancel,
    bool? dismissable,
    required BuildContext context}) {
  showDialog(
    context: context,
    barrierDismissible: dismissable ?? true,
    barrierColor: const Color.fromARGB(137, 82, 82, 82),
    builder: (context) => AlertDialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
        content: WillPopScope(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: context.titleMedium,
              ),
              const SizedBox(height: 8),
              const Divider(
                thickness: 1,
              ),
              const SizedBox(height: 8.0),
              Text(
                content,
                style: context.bodyMedium,
              ),
              const SizedBox(height: 8.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (onPressedCancel != null)
                    TextButton(
                        onPressed: onPressedCancel,
                        child: Text(LocaleKeys.general_cancel.tr())),
                  if (onPressedOK != null)
                    TextButton(
                        onPressed: onPressedOK,
                        child: Text(LocaleKeys.general_ok.tr())),
                ],
              )
            ],
          ),
          onWillPop: () async {
            return true;
          },
        )),
  );
}
