import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/shop/domain/entities/shop_list.dart';

class ShopItemWidget extends StatelessWidget {
  final Shop? shopItem;
  const ShopItemWidget({
    required this.shopItem,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          context.go(APP_PAGE.shopDetail.toPath, extra: shopItem);
        },
        child: Column(children: [
          Expanded(
              child: Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16)),
                  child: Image.network(
                    '${shopItem!.profileUrl}',
                    errorBuilder: (context, error, stackTrace) {
                      // return Assets.images.thumbnail.image(fit: BoxFit.cover);
                      return Icon(
                        Icons.photo_size_select_actual_outlined,
                        size: 100,
                        color: context.colorScheme.onTertiaryContainer,
                      );
                    },
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          )),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12),
            child: Center(
              child: Row(
                children: [
                  const Icon(Icons.store),
                  HorizontalSpaceDivider(8),
                  Expanded(
                    child: Text(
                      '${context.isEn ? shopItem!.enShopName : shopItem!.mmShopName}',
                      overflow: TextOverflow.ellipsis,
                      style: context.bodyMedium,
                    ),
                  )
                ],
              ),
            ),
          )
        ]),
      ),
    );
  }
}
