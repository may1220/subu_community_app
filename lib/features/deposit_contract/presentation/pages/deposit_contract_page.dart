import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/features/deposit_contract/presentation/cubit/deposit_contract_cubit.dart';
import 'package:vshop/features/deposit_contract/presentation/widgets/deposit_contract_list_body.dart';

class DepositContractPage extends StatelessWidget {
  const DepositContractPage({super.key});

  @override
  Widget build(BuildContext context) {
    RefreshController _refreshController =
        RefreshController(initialRefresh: false);

    void _onRefresh() async {
      context.read<DepositContractCubit>().getDepositList();

      // monitor network fetch
      await Future.delayed(const Duration(milliseconds: 1000));
      // if failed,use refreshFailed()

      _refreshController.refreshCompleted();
    }

    // return BlocProvider(
    //   create: (context) => getIt<DepositContractCubit>()..getDepositList(),
    //   child: Scaffold(
    //     appBar:  AppBar(
    // title: Text(APP_PAGE.depositContract.toTitle),
    //),
    //     body: const DepositContractListBodyWidget(),
    //   ),
    // );
    context.read<DepositContractCubit>().getDepositList();
    return Scaffold(
      appBar: AppBar(
        title: Text(APP_PAGE.depositContract.toTitle),
      ),
      body: SmartRefresher(
          enablePullDown: true,
          onRefresh: _onRefresh,
          controller: _refreshController,
          child: const DepositContractListBodyWidget()),
    );
  }
}
