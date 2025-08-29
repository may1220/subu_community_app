import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/space_divider.dart';
import 'package:vshop/core/widget/vshop_padding_container.dart';

class HomeContractWidget extends StatelessWidget {
  final String? title;
  final String? dateCaption;
  final String? date;
  final String? leadingTitle;
  final String? leadingSubtitle;
  final Function()? onClick;
  const HomeContractWidget({
    this.title,
    this.dateCaption,
    this.date,
    this.onClick,
    Key? key,
    this.leadingTitle,
    this.leadingSubtitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return VShopCustomPadding(
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onClick,
          child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: AppPadding.p16, vertical: AppPadding.p16),
              child: Row(
                children: [
                  SizedBox(
                    width: 87,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          leadingTitle ?? "Times",
                          style: context.titleMedium!.copyWith(
                            color: context.colorScheme.onSurface,
                          ),
                        ),
                        VerticalSpaceDivider(AppPadding.p6),
                        AutoSizeText(
                          (leadingSubtitle ?? "0")
                              .toCurrentLocaleNumString(context),
                          style: context.displaySmall!
                              .copyWith(fontWeight: FontWeightManager.semiBold),
                          maxLines: 1,
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 50,
                    child: VerticalDivider(
                      color: context.colorScheme.outline,
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: AppPadding.p10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            title ?? "Deposit Contract",
                            style: context.titleLarge!.copyWith(
                              color: context.colorScheme.primary,
                            ),
                          ),
                          SizedBox(
                            height: AppPadding.p14,
                          ),
                          if (date != null)
                            RichText(
                              text: TextSpan(
                                text: dateCaption ?? 'Cash Collection Date : ',
                                style: context.bodySmall!.copyWith(
                                  color: context.colorScheme.onBackground,
                                ),
                                children: [
                                  TextSpan(
                                    text: date?.toDateFormat(context) ?? '',
                                    style: context.bodySmall!.copyWith(
                                        fontWeight: FontWeightManager.light),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              )),
        ),
      ),
    );
  }
}
