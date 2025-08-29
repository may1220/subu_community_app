import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/widget/space_divider.dart';
import 'package:vshop/core/widget/vshop_padding_container.dart';
import 'package:vshop/lang/locale_keys.g.dart';

import '../../../../core/utils/util.dart';

class MemberData {
  MemberData({required this.x, required this.y});
  final String x;
  final int y;
}

class HomeMemberWidget extends StatelessWidget {
  final int? active;
  final int? inactive;
  final int? unverified;
  final int? male;
  final int? female;
  final int? total;
  const HomeMemberWidget({
    Key? key,
    this.active,
    this.inactive,
    this.unverified,
    this.male,
    this.female,
    this.total,
  }) : super(key: key);

  /// Returns the pie series with smart data labels.
  List<PieSeries<MemberData, String>> _gettSmartLabelPieSeries(context) {
    return <PieSeries<MemberData, String>>[
      PieSeries<MemberData, String>(
        dataSource: <MemberData>[
          MemberData(
              x: 'Inactive',
              y: ((inactive == 0 || active == 0) ? male : inactive) ?? 0),
          MemberData(
              x: 'Acive',
              y: ((inactive == 0 || active == 0) ? female : active) ?? 0),
        ],
        xValueMapper: (MemberData data, _) => data.x,
        yValueMapper: (MemberData data, _) => data.y,
        dataLabelMapper: (MemberData data, _) => data.x,
        radius: '120%',
        pointColorMapper: (datum, index) {
          if (index == 0) {
            return Theme.of(context).colorScheme.tertiary;
          }
          if (index == 1) {
            return Theme.of(context).colorScheme.secondary;
          }
        },
      )
    ];
  }

  @override
  Widget build(BuildContext context) {
    return VShopCustomPadding(
      child: Row(
        children: [
          Expanded(child: _memberWidget(context)),
        ],
      ),
    );
  }

  Card _memberWidget(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          context.push(APP_PAGE.members.toPath, extra: unverified);
        },
        child: VShopCustomPadding(
          child: Column(children: [
            VerticalSpaceDivider(AppPadding.p6),
            Row(
              children: [
                VShopCustomPadding(
                  horizontal: 8,
                  child: AbsorbPointer(
                    child: SizedBox(
                      height: 80,
                      width: 80,
                      child: SfCircularChart(
                        series: _gettSmartLabelPieSeries(context),
                      ),
                    ),
                  ),
                ),
                HorizontalSpaceDivider(16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        LocaleKeys.home_memberCard_title.tr(),
                        style: context.vshopTitle,
                      ),
                      VerticalSpaceDivider(AppPadding.p6),
                      (inactive == 0 || active == 0)
                          ? _maleFemaleWidget(context)
                          : _activeInactiveWidget(context),
                    ],
                  ),
                ),
              ],
            ),
            VerticalSpaceDivider(AppPadding.p6),
          ]),
        ),
      ),
    );
  }

  Row _activeInactiveWidget(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _memberCountWidget(context,
            label: LocaleKeys.home_memberCard_inactive.tr(),
            count: inactive,
            color: context.colorScheme.tertiary),
        _memberCountWidget(context,
            label: LocaleKeys.home_memberCard_active.tr(),
            count: active,
            color: context.colorScheme.secondary),
        _memberTotalWidget(context),
      ],
    );
  }

  Row _maleFemaleWidget(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _memberCountWidget(context,
            label: LocaleKeys.home_memberCard_male.tr(),
            count: male,
            color: context.colorScheme.tertiary),
        _memberCountWidget(context,
            label: LocaleKeys.home_memberCard_female.tr(),
            count: female,
            color: context.colorScheme.secondary),
        _memberTotalWidget(context),
      ],
    );
  }

  Column _memberTotalWidget(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(LocaleKeys.home_memberCard_total.tr(),
            style: context.labelSmall!.copyWith(
              fontWeight: FontWeightManager.normal,
              color: Theme.of(context).colorScheme.onSurface,
            )),
        Row(
          children: [
            Container(
              height: 10,
              width: 10,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  stops: const [.5, .5],
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                  colors: [
                    context.colorScheme.tertiary,
                    context.colorScheme.secondary, // top Right part
                  ],
                ),
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            Text("${total ?? 0}".toCurrentLocaleNumString(context),
                style: context.titleMedium!.copyWith(
                  fontWeight: FontWeightManager.semiBold,
                  color: Theme.of(context).colorScheme.primary,
                )),
          ],
        ),
      ],
    );
  }

  Column _memberCountWidget(BuildContext context, {label, count, color}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: context.labelSmall!.copyWith(
              fontWeight: FontWeightManager.normal,
              color: Theme.of(context).colorScheme.onSurface,
            )),
        Row(
          children: [
            Container(
              color: color,
              height: 10,
              width: 10,
            ),
            const SizedBox(
              width: 10,
            ),
            Text("${count ?? 0}".toCurrentLocaleNumString(context),
                style: context.titleMedium!.copyWith(
                  fontWeight: FontWeightManager.semiBold,
                  color: Theme.of(context).colorScheme.primary,
                )),
          ],
        ),
      ],
    );
  }
}
