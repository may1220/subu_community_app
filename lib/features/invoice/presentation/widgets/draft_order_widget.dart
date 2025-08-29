import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:skeletons/skeletons.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/util.dart';

import '../../../../core/widget/empty_search_widget.dart';
import '../../../../core/widget/error_widget.dart';
import '../../../../core/widget/space_divider.dart';
import '../../../../core/widget/vshop_padding_container.dart';
import '../../../../lang/locale_keys.g.dart';
import '../cubit/order/draft_order_cubit.dart';

class DraftOrderWidget extends StatelessWidget {
  const DraftOrderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<DraftOrderCubit>().getOrderList();

    RefreshController _refreshController =
        RefreshController(initialRefresh: false);

    void _onRefresh() async {
      context.read<DraftOrderCubit>().getOrderList();
      // monitor network fetch
      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use refreshFailed()

      _refreshController.refreshCompleted();
    }

    void _onLoading() async {
      // monitor network fetch
      context.read<DraftOrderCubit>().loadMore(isSettled: false);

      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use loadFailed(),if no data return,use LoadNodata()

      _refreshController.loadComplete();
    }

    return BlocBuilder<DraftOrderCubit, DraftOrderState>(
      builder: (context, state) {
        switch (state.status) {
          case Status.initial:
            return const SizedBox();
          case Status.loading:
            return Center(
                child: SkeletonListView(
              scrollable: false,
              itemCount: 15,
              item: SkeletonListTile(
                verticalSpacing: 12,
                titleStyle: SkeletonLineStyle(
                    height: 16,
                    minLength: 200,
                    randomLength: true,
                    borderRadius: BorderRadius.circular(12)),
                subtitleStyle: SkeletonLineStyle(
                    height: 12,
                    maxLength: 200,
                    randomLength: true,
                    borderRadius: BorderRadius.circular(12)),
                hasSubtitle: true,
              ),
            ));
          case Status.success:
            return SmartRefresher(
                enablePullDown: true,
                enablePullUp: true,
                onRefresh: _onRefresh,
                onLoading: _onLoading,
                controller: _refreshController,
                child: state.orderList.isEmpty
                    ? const EmptyWidget(
                        type: EmptyWidgetType.fetch,
                      )
                    : ListView.separated(
                        separatorBuilder: (BuildContext context, int index) {
                          return Divider(
                            color: context.colorScheme.outline,
                          );
                        },
                        itemCount: state.orderList.length,
                        itemBuilder: ((context, index) {
                          var orderData = state.orderList[index];
                          return InkWell(
                            onTap: () {
                              context.pushNamed(APP_PAGE.orderDetail.toName,
                                  extra: {'id': orderData.id, 'draft': true});
                            },
                            child: VShopCustomPadding(
                              verticle: AppPadding.p8,
                              child: Column(children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${orderData.orderId}',
                                      style: context.bodyMedium,
                                    ),
                                    Text(
                                      '${orderData.orderedDate}'
                                          .toDateTimeFormat(context),
                                      style: context.bodySmall,
                                    )
                                  ],
                                ),
                                VerticalSpaceDivider(AppPadding.p8),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '#${orderData.committeeId}',
                                      style: context.bodySmall!.toColor(
                                          color: context.colorScheme.primary),
                                    ),
                                    Text(
                                      LocaleKeys.general_total.tr(),
                                      style: context.labelSmall,
                                    )
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${orderData.villageEnName}',
                                      style: context.titleMedium,
                                    ),
                                    Text(
                                      '${orderData.totalAmount}',
                                      style: context.titleMedium,
                                    )
                                  ],
                                ),
                              ]),
                            ),
                          );
                        })));

          case Status.searchSuccess:
            return SmartRefresher(
                enablePullDown: true,
                enablePullUp: true,
                onRefresh: _onRefresh,
                onLoading: _onLoading,
                controller: _refreshController,
                child: state.searchedOrderList.isEmpty
                    ? const EmptyWidget(
                        type: EmptyWidgetType.fetch,
                      )
                    : ListView.separated(
                        separatorBuilder: (BuildContext context, int index) {
                          return Divider(
                            color: context.colorScheme.outline,
                          );
                        },
                        itemCount: state.searchedOrderList.length,
                        itemBuilder: ((context, index) {
                          var orderData = state.searchedOrderList[index];
                          return InkWell(
                            onTap: () {
                              context.pushNamed(APP_PAGE.orderDetail.toName,
                                  extra: orderData.id);
                            },
                            child: VShopCustomPadding(
                              verticle: AppPadding.p8,
                              child: Column(children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${orderData.orderId}',
                                      style: context.bodyMedium,
                                    ),
                                    Text(
                                      '${orderData.orderedDate}'
                                          .toDateTimeFormat(context),
                                      style: context.bodySmall,
                                    )
                                  ],
                                ),
                                VerticalSpaceDivider(AppPadding.p8),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '#${orderData.committeeId}',
                                      style: context.bodySmall!.toColor(
                                          color: context.colorScheme.primary),
                                    ),
                                    Text(
                                      LocaleKeys.general_total.tr(),
                                      style: context.labelSmall,
                                    )
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '${orderData.villageEnName}',
                                      style: context.titleMedium,
                                    ),
                                    Text(
                                      '${orderData.totalAmount}',
                                      style: context.titleMedium,
                                    )
                                  ],
                                ),
                              ]),
                            ),
                          );
                        })));

          case Status.error:
            return FailureErrorWidget(failure: state.failure);
        }
      },
    );
  }
}
