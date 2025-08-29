import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vshop/core/widget/empty_search_widget.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/deposit_contract/domain/entities/deposit_contract_response.dart';
import 'package:vshop/features/deposit_contract/presentation/cubit/deposit_contract_cubit.dart';

import 'widget.dart';

class DepositContractListBodyWidget extends StatelessWidget {
  const DepositContractListBodyWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    DepositContractState state = context.watch<DepositContractCubit>().state;

    switch (state.status) {
      case DepositStatus.initial:
        break;
      case DepositStatus.loading:
        return const Center(
          child: ContractLoadingWidget(),
        );
      case DepositStatus.success:
        if (state.depositList!.isEmpty) {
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
                    ? state.depositList!.length
                    : state.depositList!.length + 1,
                itemBuilder: ((context, index) {
                  if (index >= state.depositList!.length) {
                    return const ContractLoadingWidget();
                  } else {
                    DepositContract depositContract = state.depositList![index];
                    return DepositContractItem(
                        depositContract: depositContract);
                  }
                }),
                onPageChanged: (value) async {
                  if (value == state.depositList!.length - 1) {
                    context.read<DepositContractCubit>().loadMore();
                  }
                },
              ),
            ),
          );
        });
      case DepositStatus.failure:
        return FailureErrorWidget(failure: state.failure!);
    }
    return Container();
  }
}
