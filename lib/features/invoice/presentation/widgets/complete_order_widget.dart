import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:skeletons/skeletons.dart';
import 'package:vshop/core/extension/extensions.dart';
import 'package:vshop/core/extension/string_extension.dart';
import '../../../../core/utils/resources/app_padding.dart';
import '../../../../core/utils/resources/app_pages.dart';
import '../../../../core/widget/empty_search_widget.dart';
import '../../../../core/widget/error_widget.dart';
import '../../../../core/widget/space_divider.dart';
import '../../../../core/widget/vshop_padding_container.dart';
import '../../../../lang/locale_keys.g.dart';
import '../cubit/order/complete_order_cubit.dart';
import '../cubit/order/draft_order_cubit.dart';

class CompleteOrderWidget extends StatelessWidget {
  const CompleteOrderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<CompleteOrderCubit>().getOrderList();

    RefreshController _refreshController =
        RefreshController(initialRefresh: false);

    void _onRefresh() async {
      context.read<CompleteOrderCubit>().getOrderList();
      // monitor network fetch
      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use refreshFailed()

      _refreshController.refreshCompleted();
    }

    void _onLoading() async {
      // monitor network fetch
      context.read<CompleteOrderCubit>().loadMore(isSettled: false);

      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use loadFailed(),if no data return,use LoadNodata()

      _refreshController.loadComplete();
    }

    return BlocBuilder<CompleteOrderCubit, CompleteOrderState>(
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
                                  extra: {'id': orderData.id, 'draft': false});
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
            return state.searchedOrderList.isEmpty
                ? const EmptyWidget(
                    type: EmptyWidgetType.search,
                  )
                : ListView.builder(
                    itemCount: state.searchedOrderList.length,
                    itemBuilder: ((context, index) {
                      return Text(
                          '${state.searchedOrderList[index].villageEnName}');
                    }));
          case Status.error:
            return FailureErrorWidget(failure: state.failure);
        }
      },
    );
  }
}
