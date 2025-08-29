import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/features/app/domain/entities/version_update.dart';

Future<void> showUpdateDialog(
    BuildContext context, VersionUpdate? versionUpdate,
    {Function()? onOkClickDirect,
    Function()? onClickPlaystore,
    Function()? onCancelClick}) async {
  showDialog(
    context: context,
    barrierDismissible: !versionUpdate!.isForcedUpdate,
    barrierColor: const Color.fromARGB(137, 82, 82, 82),
    builder: (context) => AlertDialog(
      title: const Text('Update Available'),
      scrollable: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      content: WillPopScope(
        child: SizedBox(
          height: 250,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Version - ${versionUpdate.versionName}",
                style: context.bodyMedium,
              ),
              const SizedBox(
                height: 16,
              ),
              SizedBox(
                height: 200,
                width: 400,
                child: SingleChildScrollView(
                  child: Html(
                    shrinkWrap: true,
                    data: '${versionUpdate.changeLog}',
                  ),
                ),
              ),
            ],
          ),
        ),
        onWillPop: () async {
          if (!versionUpdate.isForcedUpdate) {
            onCancelClick!();
          }
          return !versionUpdate.isForcedUpdate;
        },
      ),
      actions: [
        !versionUpdate.isForcedUpdate
            ? TextButton(onPressed: onCancelClick, child: const Text("Cancel"))
            : const SizedBox(),
        TextButton(
            onPressed: onOkClickDirect, child: const Text("Direct Download")),
        TextButton(onPressed: onClickPlaystore, child: const Text("PlayStore")),
      ],
    ),
  );
}
