import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/empty_search_widget.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/deposit_contract/presentation/widgets/contract_loading.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_list.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/loan_contract_list/loan_contract_cubit.dart';
import 'package:vshop/features/loan_contract/presentation/widgets/loan_contract_item.dart';

class LoanContractListBodyWidget extends StatelessWidget {
  const LoanContractListBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    RefreshController _refreshController =
        RefreshController(initialRefresh: false);

    void _onRefresh() async {
      context.read<LoanContractCubit>().getLoanList();

      // monitor network fetch
      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use refreshFailed()

      _refreshController.refreshCompleted();
    }

    ValueNotifier<String> monthNotifier =
        ValueNotifier(DateTime.now().toIso8601String());

    LoanContractState state = context.watch<LoanContractCubit>().state;

    switch (state.status) {
      case LoanContractStatus.initial:
        // TODO: Handle this case.
        break;
      case LoanContractStatus.loading:
        return const Center(
          child: ContractLoadingWidget(),
        );
      case LoanContractStatus.success:
        if (state.loanList!.isEmpty) {
          return const EmptyWidget();
        }
        monthNotifier.value = state.loanList![0].contractDate!;
        return Column(
          children: [
            Expanded(
              child: Center(
                child: SmartRefresher(
                  enablePullDown: true,
                  onRefresh: _onRefresh,
                  controller: _refreshController,
                  child: SingleChildScrollView(
                    child: LayoutBuilder(builder: (context, constraint) {
                      return SizedBox(
                        height: 600,
                        child: PageView.builder(
                          clipBehavior: Clip.antiAlias,
                          controller: PageController(
                              viewportFraction: 320 / constraint.maxWidth,
                              keepPage: false),
                          itemCount: state.hasReachedMax ?? false
                              ? state.loanList!.length
                              : state.loanList!.length + 1,
                          itemBuilder: ((context, index) {
                            LoanContract loanContract = state.loanList![index];
                            return LoanContractItem(
                              loanContract: loanContract,
                              onTab: () {},
                            );
                          }),
                          onPageChanged: (value) async {
                            LoanContract loanContract = state.loanList![value];
                            monthNotifier.value = loanContract.contractDate!;
                            if (value == state.loanList!.length - 1) {
                              context.read<LoanContractCubit>().loadMore();
                            }
                          },
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ),
            //Spacer(),
            ValueListenableBuilder<String>(
              valueListenable: monthNotifier,
              builder: (ctx, month, child) {
                return Column(
                  children: [
                    Text(
                      '${DateFormat('d', context.locale.toLanguageTag()).format(
                        DateTime.parse(month),
                      )}, ${DateFormat('MMMM', context.locale.toLanguageTag()).format(
                        DateTime.parse(month),
                      )}',
                      style: context.headlineSmall!.toColor(
                          color: Theme.of(context).colorScheme.surfaceVariant),
                    ),
                    Text(
                      DateFormat('yyyy', context.locale.toLanguageTag()).format(
                        DateTime.parse(month),
                      ),
                      style: context.displayLarge!.toColor(
                          color: Theme.of(context).colorScheme.surfaceVariant),
                    ),
                  ],
                );
              },
            ),
            VerticalSpaceDivider(24),
          ],
        );
      case LoanContractStatus.failure:
        return FailureErrorWidget(failure: state.failure!);
    }
    return Container();
  }
}
