import 'package:flutter/material.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/widget/vshop_padding_container.dart';
import 'package:vshop/features/notifications/domain/entities/notification_list.dart';

import '../../../../core/utils/util.dart';

class NotificationItem extends StatelessWidget {
  final NotificationData notificationData;
  final Function()? onTab;
  const NotificationItem({Key? key, required this.notificationData, this.onTab})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTab,
      child: VShopCustomPadding(
        child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          SizedBox(
            height: 50,
            child: VerticalDivider(
              thickness: 3,
              width: 10,
              color: getNotificationColor(notificationData.type),
            ),
          ),
          const SizedBox(
            width: 8,
          ),
          Icon(
            getNotificationIconData(notificationData.type),
            color: getNotificationColor(notificationData.type),
          ),
          const SizedBox(
            width: 12,
          ),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      notificationData.title ?? '',
                      style: context.titleMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text((notificationData.updatedAt ?? '').toDateFormat(context),
                      style: context.bodyMedium!.copyWith(
                        overflow: TextOverflow.ellipsis,
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.5),
                      ))
                ],
              ),
              Text(notificationData.body ?? '',
                  //textScaleFactor: 1.2,
                  style: context.bodyMedium!.copyWith(
                    overflow: TextOverflow.ellipsis,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withOpacity(0.5),
                  ))
            ],
          ))
        ]),
      ),
    );
  }
}
