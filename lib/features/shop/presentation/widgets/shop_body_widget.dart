import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:vshop/core/widget/empty_search_widget.dart';
import 'package:vshop/core/widget/error_widget.dart';

import 'package:vshop/features/shop/presentation/cubit/shop_cubit.dart';

import 'shop_loading_item_widget.dart';
import 'widget.dart';

class ShopListBodyWidget extends StatelessWidget {
  const ShopListBodyWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    RefreshController _refreshController =
        RefreshController(initialRefresh: false);

    void _onRefresh() async {
      debugPrint('onrefersh shop');
      context.read<ShopCubit>().getShops();
      // monitor network fetch
      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use refreshFailed()

      _refreshController.refreshCompleted();
    }

    return BlocBuilder<ShopCubit, ShopState>(
      builder: (context, state) {
        return SmartRefresher(
          enablePullDown: true,
          onRefresh: _onRefresh,
          controller: _refreshController,
          child: state.maybeWhen(
              loading: () {
                return const ShopLoadingWidget();
              },
              success: (shops) {
                var data = shops?.township!;
                if (data == null || data.isEmpty) {
                  return const Center(
                    child: EmptyWidget(
                      type: EmptyWidgetType.fetch,
                    ),
                  );
                }
                return ShopListViewWidget(data: data);
              },
              searchSuccess: (searchedShops, shops) {
                var data = searchedShops?.township!;

                if (data == null || data.isEmpty) {
                  return const EmptyWidget(
                    type: EmptyWidgetType.search,
                  );
                }
                return ShopListViewWidget(data: data);
              },
              error: (failure) => FailureErrorWidget(
                    failure: failure,
                  ),
              orElse: () {
                return const SizedBox();
              }),
        );
      },
    );
  }
}
