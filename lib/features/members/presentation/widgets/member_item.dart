import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/space_divider.dart';
import 'package:vshop/core/widget/vshop_padding_container.dart';
import 'package:vshop/features/members/domain/entities/member_list.dart';

import '../../../../gen/assets.gen.dart';

class MemberItem extends StatelessWidget {
  final MemberData memberData;
  final Function()? onPressed;
  const MemberItem({Key? key, required this.memberData, this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed ??
          () => context.pushNamed(APP_PAGE.memberProfile.toName,
              queryParameters: {'id': memberData.memberId}),
      child: VShopCustomPadding(
        verticle: 8,
        child: Row(children: [
          SizedBox(
            height: 60,
            width: 60,
            child: CircleAvatar(
              radius: 40,
              backgroundColor: context.colorScheme.surfaceVariant,
              backgroundImage: Assets.images.person.provider(),
              foregroundImage:
                  NetworkImage(memberData.profileImagePath ?? '', scale: 1.0),
            ),
          ),
          // CachedNetworkImage(
          //   imageUrl: memberData.profileImagePath ?? '',
          //   httpHeaders: {"Host": "", "": ""},
          //   height: 60,
          //   width: 60,
          // ),
          HorizontalSpaceDivider(16),
          Expanded(
              child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    memberData.mmName,
                    style: context.titleMedium!.copyWith(
                        fontWeight: FontWeightManager.medium,
                        color: Theme.of(context).colorScheme.onBackground),
                  ),
                  Text(
                    '#${memberData.memberId}',
                    style: context.bodySmall!.copyWith(
                        fontWeight: FontWeightManager.normal,
                        color: Theme.of(context).colorScheme.tertiary),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    context.isEn
                        ? memberData.position!.enName
                        : memberData.position!.mmName,
                    style: context.bodyMedium!.copyWith(
                        fontWeight: FontWeightManager.normal,
                        color: Theme.of(context).colorScheme.onSurfaceVariant),
                  ),
                  Text(
                    memberData.createdAt.toDateTimeFormat(context),
                    style: context.bodySmall!.copyWith(
                        fontWeight: FontWeightManager.medium,
                        color: Theme.of(context).colorScheme.onSurfaceVariant),
                  ),
                ],
              )
            ],
          ))
        ]),
      ),
    );
  }
}
