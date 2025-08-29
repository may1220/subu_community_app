import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vshop/core/utils/resources/app_pages.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/shop/presentation/cubit/shop_cubit.dart';
import '../widgets/widget.dart';

class ShopListPage extends StatelessWidget {
  const ShopListPage({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<ShopCubit>().getInitialShops();
    var searchController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text(APP_PAGE.shops.toTitle),
        bottom: PreferredSize(
          preferredSize:
              Size(MediaQuery.of(context).size.width, kToolbarHeight),
          child: VShopCustomPadding(
              child: VShopSearchForm(
            controller: searchController,
            onClearText: () {
              context.read<ShopCubit>().clearSearch();
            },
            onFieldSubmitted: (value) {
              if (value.isNotEmpty) {
                context.read<ShopCubit>().searchShops(value);
              }
            },
          )),
        ),
      ),
      body: const ShopListBodyWidget(),
    );
  }
}
