import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/empty_search_widget.dart';
import 'package:vshop/core/widget/vshop_dropdown_field.dart';
import 'package:vshop/core/widget/vshop_padding_container.dart';
import 'package:vshop/features/transactions/presentation/cubit/transactions_cubit.dart';
import 'package:vshop/features/transactions/presentation/widgets/transaction_item.dart';
import 'package:vshop/injection/injection_container.dart';

class TransactionListPage extends StatelessWidget {
  const TransactionListPage({super.key});

  @override
  Widget build(BuildContext context) {
    RefreshController? controller = RefreshController();
    return BlocProvider(
        create: (context) =>
            getIt<TransactionsCubit>()..getTransactions(DateTime.now().year),
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              APP_PAGE.transactionList.toTitle,
            ),
            actions: [
              VShopCustomPadding(
                child: BlocBuilder<TransactionsCubit, TransactionsState>(
                  builder: (context, state) {
                    List<int>? years = state.mapOrNull(
                      success: (value) {
                        return value.transactionsObject.years;
                      },
                    );
                    return years == null || years.isEmpty
                        ? const SizedBox()
                        : SizedBox(
                            width: 100,
                            child: VShopDropDownButton(
                                type: DropDownType.small,
                                menuItems: years.map((e) => '$e').toList(),
                                onChanged: ((value) {
                                  context
                                      .read<TransactionsCubit>()
                                      .getTransactions(int.parse('$value'));
                                })));
                  },
                ),
              )
            ],
          ),
          body: BlocBuilder<TransactionsCubit, TransactionsState>(
            builder: (context, state) {
              return state.maybeWhen(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  success: (transactionObject, transactionsList, hasReachMax,
                      currentPage) {
                    var transactionList = transactionsList;
                    return SmartRefresher(
                      controller: controller,
                      enablePullDown: true,
                      enablePullUp: true,
                      onRefresh: () async {
                        context.read<TransactionsCubit>().getTransactions(
                            int.parse(transactionObject.currentYear));
                        await Future.delayed(
                            const Duration(milliseconds: 1000));

                        controller.refreshCompleted();
                      },
                      onLoading: () async {
                        context.read<TransactionsCubit>().loadMore();
                        await Future.delayed(
                            const Duration(milliseconds: 1000));

                        controller.loadComplete();
                      },
                      child: transactionList.isNotEmpty
                          ? ListView.separated(
                              itemCount: transactionList.length,
                              itemBuilder: ((context, index) {
                                return TransactionItem(
                                    transactionList: transactionList[index]);
                              }),
                              separatorBuilder: (context, index) {
                                return SizedBox(
                                    // child: Divider(
                                    //   color: context.colorScheme.outline,
                                    // ),
                                    );
                              },
                            )
                          : const EmptyWidget(
                              type: EmptyWidgetType.fetch,
                            ),
                    );
                  },
                  orElse: () {
                    return const SizedBox();
                  });
            },
          ),
        ));
  }
}
