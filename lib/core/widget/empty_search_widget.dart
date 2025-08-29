import 'package:flutter/material.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/space_divider.dart';
import 'package:vshop/gen/assets.gen.dart';

enum EmptyWidgetType { fetch, search }

class EmptyWidget extends StatelessWidget {
  final EmptyWidgetType? type;
  final String? data;
  const EmptyWidget({Key? key, this.data, this.type = EmptyWidgetType.fetch})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        type == EmptyWidgetType.fetch
            ? Assets.images.noData.image(
                width: 125,
                height: 125,
              )
            : Assets.images.empty.image(
                width: 125,
                height: 125,
              ),
        VerticalSpaceDivider(16),
        Center(
          child: Text(
            type == EmptyWidgetType.fetch
                ? data ?? (context.isEn ? "No Data" : "မရှိသေးပါ")
                : data ??
                    (context.isEn
                        ? "Sorry , no search result"
                        : "ရှာဖွေမှု မတွေ့ရှိပါ"),
            style: context.headline6!.toNormal,
          ),
        ),
      ],
    );
  }
}
