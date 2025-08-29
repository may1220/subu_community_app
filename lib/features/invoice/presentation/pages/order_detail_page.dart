import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/util.dart';
import '../../../../../core/widget/empty_search_widget.dart';
import '../../../../../core/widget/space_divider.dart';
import '../../../../../core/widget/vshop_padding_container.dart';
import '../../../../../core/widget/vshop_search_widget.dart';
import '../../../../../lang/locale_keys.g.dart';
import '../../../../core/widget/qr_scanner_page.dart';
import '../cubit/order/detail/order_detail_cubit.dart';

class OrderDetailPage extends StatefulWidget {
  final Map order;
  const OrderDetailPage({super.key, required this.order});

  @override
  State<OrderDetailPage> createState() => _OrderDetailPageState();
}

class _OrderDetailPageState extends State<OrderDetailPage> {
  @override
  void initState() {
    if (widget.order['draft']) {
      context
          .read<OrderDetailCubit>()
          .getDraftOrderDetail(settlementId: widget.order['id']);
    } else {
      context
          .read<OrderDetailCubit>()
          .getUnsettleOrderDetail(settlementId: widget.order['id']);
    }

    super.initState();
  }

  TabBar tabBarsWidget(BuildContext context) {
    return TabBar(
      indicatorColor: context.colorScheme.primary,
      onTap: ((index) {
        if (index == 0) {
          context
              .read<OrderDetailCubit>()
              .getDraftOrderDetail(settlementId: widget.order['id']);
        }
        if (index == 1) {
          context
              .read<OrderDetailCubit>()
              .getUnsettleOrderDetail(settlementId: widget.order['id']);
        }
      }),
      tabs: [
        Tab(
          child: Text(
            'လက်ခံရရှိရန်'.hardCode,
            style: context.bodyMedium,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Tab(
          child: Text(
            'ရရှိပြီး'.hardCode,
            style: context.bodyMedium,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  AppBar appBar(BuildContext context, TextEditingController searchController,
      TabController? tabController) {
    return AppBar(
      title: Text(
        APP_PAGE.orders.toTitle,
      ),
      bottom: PreferredSize(
          preferredSize: Size(MediaQuery.of(context).size.width,
              (widget.order['draft']) ? 200 : (200 - kToolbarHeight)),
          child: Column(
            children: [
              BlocBuilder<OrderDetailCubit, OrderDetailState>(
                builder: (context, state) {
                  return VShopCustomPadding(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('အကြွေးဖြင့်ရောင်းထားငွေ'.hardCode),
                            Text('${state.pointPayAmount}'),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('လက်ငင်းရောင်းထားငွေ'.hardCode),
                            Text('${state.cashDownAmount}'),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('စုစုပေါင်းရောင်းထားငွေ'.hardCode),
                            Text('${state.totalAmount}'),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
              VShopCustomPadding(
                child: VShopSearchForm(
                  controller: searchController,
                  withQr: true,
                  onQRButtonClick: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            fullscreenDialog: true,
                            builder: (_) {
                              return const QRScannerPage(pushFromSearch: true);
                            })).then((value) {
                      if (value != null) {
                        searchController.text = value;
                        onSubmitted(tabController, context, value);
                      }
                    });
                  },
                  // hint: LocaleKeys.general_search.tr(),
                  onClearText: () {
                    clearSearch(tabController, context);
                  },
                  onFieldSubmitted: (value) {
                    onSubmitted(tabController, context, value);
                  },
                ),
              ),
              if (widget.order['draft']) tabBarsWidget(context),
            ],
          )),
    );
  }

  TabBarView body() {
    return TabBarView(children: [
      invoiceTabBody(),
      invoiceTabBody(),
    ]);
  }

  BlocBuilder<OrderDetailCubit, OrderDetailState> invoiceTabBody() {
    return BlocBuilder<OrderDetailCubit, OrderDetailState>(
      builder: (context, state) {
        switch (state.status) {
          case Status.initial:
            return const Center(child: Text('initial'));
          case Status.loading:
            return const Center(child: CircularProgressIndicator());
          case Status.success:
            if (state.invoiceList.isEmpty) {
              return const EmptyWidget(
                type: EmptyWidgetType.fetch,
              );
            }
            return ListView.builder(
              itemCount: state.invoiceList.length,
              itemBuilder: (context, index) {
                var invoiceData = state.invoiceList[index];
                return InkWell(
                  onTap: () {
                    context.pushNamed(APP_PAGE.invoiceDetail.toName,
                        extra: invoiceData.id);
                  },
                  child: VShopCustomPadding(
                    verticle: AppPadding.p8,
                    child: Column(children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            invoiceData.invoiceId,
                            style: context.bodyMedium,
                          ),
                          Text(
                            invoiceData.settlementDate
                                .toDateTimeFormat(context),
                            style: context.bodySmall,
                          )
                        ],
                      ),
                      VerticalSpaceDivider(AppPadding.p8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '#${invoiceData.memberId}',
                            style: context.bodySmall!
                                .toColor(color: context.colorScheme.primary),
                          ),
                          Text(
                            LocaleKeys.general_total.tr(),
                            style: context.labelSmall,
                          )
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            invoiceData.memberMmName,
                            style: context.titleMedium,
                          ),
                          Text(
                            '${invoiceData.totalAmount}',
                            style: context.titleMedium,
                          )
                        ],
                      ),
                    ]),
                  ),
                );
              },
            );
          case Status.error:
            return const Center(child: Text('error'));
        }
      },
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
          body: (widget.order['draft']) ? body() : invoiceTabBody(),
        );
      }),
    );
  }

  void clearSearch(TabController? tabController, BuildContext context) {
    if (!widget.order['draft']) {
      context
          .read<OrderDetailCubit>()
          .getUnsettleOrderDetail(settlementId: widget.order['id']);
      return;
    }
    if (tabController!.index == 0) {
      context
          .read<OrderDetailCubit>()
          .getDraftOrderDetail(settlementId: widget.order['id']);
    }
    if (tabController.index == 1) {
      context
          .read<OrderDetailCubit>()
          .getUnsettleOrderDetail(settlementId: widget.order['id']);
    }
  }

  void onSubmitted(
      TabController? tabController, BuildContext context, String value) {
    if (!widget.order['draft']) {
      context
          .read<OrderDetailCubit>()
          .searchUnsettle(value, settlementId: widget.order['id']);
      return;
    }
    if (tabController!.index == 0) {
      context
          .read<OrderDetailCubit>()
          .searchDraft(value, settlementId: widget.order['id']);
    } else if (tabController.index == 1) {
      context
          .read<OrderDetailCubit>()
          .searchUnsettle(value, settlementId: widget.order['id']);
    }
  }
}
