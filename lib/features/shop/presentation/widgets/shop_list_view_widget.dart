import 'package:flutter/material.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/empty_search_widget.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/shop/domain/entities/shop_list.dart';
import 'widget.dart';

class ShopListViewWidget extends StatelessWidget {
  final List<Township> data;

  const ShopListViewWidget({
    Key? key,
    required this.data,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var controller = ScrollController();
    return ListView.builder(
        itemCount: data.length,
        controller: controller,
        itemBuilder: ((context, index) {
          var shopsInTownship = data[index];
          return VShopCustomPadding(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                VerticalSpaceDivider(16),
                Text(
                    context.isEn
                        ? shopsInTownship.enTownshipName!
                        : shopsInTownship.mmTownshipName!,
                    style: context.bodyLarge!.copyWith(
                      fontWeight: FontWeightManager.medium,
                    )),
                VerticalSpaceDivider(8),
                shopsInTownship.shops!.isNotEmpty
                    ? GridView(
                        controller: controller,
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                                mainAxisSpacing: 8,
                                crossAxisSpacing: 8,
                                mainAxisExtent: 180,
                                maxCrossAxisExtent: 182),
                        children: shopsInTownship.shops!
                            .map((e) => ShopItemWidget(
                                  shopItem: e,
                                ))
                            .toList(),
                      )
                    : Container()
              ],
            ),
          );
        }));
  }
}
