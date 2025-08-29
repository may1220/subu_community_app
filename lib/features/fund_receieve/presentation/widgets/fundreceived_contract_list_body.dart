import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vshop/core/widget/empty_search_widget.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/fund_receieve/domain/entities/fundreceived_contract_response.dart';
import 'package:vshop/features/fund_receieve/presentation/cubit/fundreceived_contract_cubit.dart';
import 'widget.dart';

class FundReceivedContractListBodyWidget extends StatelessWidget {
  const FundReceivedContractListBodyWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    FundReceivedContractState state =
        context.watch<FundReceivedContractCubit>().state;

    switch (state.status) {
      case FundReceivedStatus.initial:
        break;
      case FundReceivedStatus.loading:
        return const Center(
          child: ContractLoadingWidget(),
        );
      case FundReceivedStatus.success:
        if (state.fundReceivedList!.isEmpty) {
          return const EmptyWidget();
        }
        return LayoutBuilder(builder: (context, constraint) {
          return Center(
            child: SizedBox(
              height: 570,
              child: PageView.builder(
                controller: PageController(
                    viewportFraction: 320 / constraint.maxWidth,
                    keepPage: false),
                itemCount: state.hasReachedMax ?? false
                    ? state.fundReceivedList!.length
                    : state.fundReceivedList!.length + 1,
                itemBuilder: ((context, index) {
                  if (index >= state.fundReceivedList!.length) {
                    return const ContractLoadingWidget();
                  } else {
                    FundReceivedContract fundReceivedList =
                        state.fundReceivedList![index];
                    return FundReceivedContractItem(
                        fundReceivedContract: fundReceivedList);
                  }
                }),
                onPageChanged: (value) async {
                  if (value == state.fundReceivedList!.length - 1) {
                    context.read<FundReceivedContractCubit>().loadMore();
                  }
                },
              ),
            ),
          );
        });
      case FundReceivedStatus.failure:
        return FailureErrorWidget(failure: state.failure!);
    }
    return Container();
  }
}
