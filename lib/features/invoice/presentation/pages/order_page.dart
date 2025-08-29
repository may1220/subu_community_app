import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vshop/core/extension/extensions.dart';

import '../../../../../core/widget/vshop_padding_container.dart';
import '../../../../../core/widget/vshop_search_widget.dart';
import '../../../../../lang/locale_keys.g.dart';
import '../../../../core/utils/resources/app_pages.dart';
import '../cubit/order/complete_order_cubit.dart';
import '../cubit/order/draft_order_cubit.dart';
import '../widgets/complete_order_widget.dart';
import '../widgets/draft_order_widget.dart';

class OrderPage extends StatelessWidget {
  const OrderPage({super.key});

  void clearSearch(TabController? tabController, BuildContext context) {
    if (tabController!.index == 0) {
      context.read<DraftOrderCubit>().clearSearch();
    } else if (tabController.index == 1) {
      context.read<CompleteOrderCubit>().clearSearch();
    }
  }

  void onSubmitted(
      TabController? tabController, BuildContext context, String value) {
    if (tabController!.index == 0) {
      context.read<DraftOrderCubit>().searchInvoice(value: value);
    } else if (tabController.index == 1) {
      context.read<CompleteOrderCubit>().searchInvoice(value: value);
    }
  }

  TabBarView body() {
    return const TabBarView(children: [
      DraftOrderWidget(),
      CompleteOrderWidget(),
    ]);
  }

  TabBar tabBarsWidget(BuildContext context) {
    return TabBar(
      indicatorColor: context.colorScheme.primary,
      onTap: ((index) {}),
      tabs: [
        Tab(
          child: Text(
            'ရောင်းရန်',
            style: context.bodyMedium,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Tab(
          child: Text(
            'ရောင်းပြီး',
            style: context.bodyMedium,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    var searchController = TextEditingController();

    return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Builder(builder: (context) {
        final TabController tabController = DefaultTabController.of(context);
        return Scaffold(
          appBar: appBar(context, searchController, tabController),
          body: body(),
        );
      }),
    );
  }

  AppBar appBar(BuildContext context, TextEditingController searchController,
      TabController? tabController) {
    return AppBar(
      title: Text(
        APP_PAGE.orders.toTitle,
      ),
      bottom: PreferredSize(
          preferredSize: Size(MediaQuery.of(context).size.width, 110),
          child: Column(
            children: [
              VShopCustomPadding(
                child: VShopSearchForm(
                  controller: searchController,
                  // hint: LocaleKeys.general_search.tr(),
                  onClearText: () {
                    clearSearch(tabController, context);
                  },
                  onFieldSubmitted: (value) {
                    onSubmitted(tabController, context, value);
                  },
                ),
              ),
              tabBarsWidget(context),
            ],
          )),
    );
  }
}
