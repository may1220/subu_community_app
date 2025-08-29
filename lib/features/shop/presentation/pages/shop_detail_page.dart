import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:full_screen_image/full_screen_image.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/utils/access_function.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/shop/domain/entities/shop_list.dart';
import 'package:vshop/lang/locale_keys.g.dart';

class ShopDetailPage extends StatelessWidget {
  final Shop shopItem;

  const ShopDetailPage({required this.shopItem, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.33,
            child: Stack(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.265,
                  child: Row(
                    children: [
                      Expanded(
                        child: Image.network(
                          '${shopItem.bannerUrl}',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(
                              Icons.photo_size_select_actual_outlined,
                              size: 200,
                              color: context.colorScheme.tertiaryContainer,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: IconButton(
                      onPressed: () {
                        context.pop();
                      },
                      icon: const Icon(
                        Icons.close,
                      )),
                ),
                Positioned(
                  bottom: 0,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: Container(
                      height: 120,
                      width: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: context.colorScheme.background,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                              color: context.theme.colorScheme.primary
                                  .withAlpha(50)),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: FullScreenWidget(
                            disposeLevel: DisposeLevel.High,
                            child: Center(
                              child: Hero(
                                tag: "shopProfile",
                                child: Image.network(
                                  '${shopItem.profileUrl}',
                                  errorBuilder: (context, error, stackTrace) {
                                    // return Assets.images.thumbnail
                                    //     .image(fit: BoxFit.cover);
                                    return Icon(
                                      Icons.photo_size_select_actual_outlined,
                                      size: 100,
                                      color:
                                          context.colorScheme.tertiaryContainer,
                                    );
                                  },
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
          VerticalSpaceDivider(16),
          VShopCustomPadding(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${context.isEn ? shopItem.enShopName : shopItem.mmShopName}',
                  style: context.titleLarge,
                ),
                VerticalSpaceDivider(16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.phone),
                        HorizontalSpaceDivider(16),
                        Text(
                          '${shopItem.phoneNumber!.first}',
                          style: context.bodyMedium,
                        )
                      ],
                    ),
                    SizedBox(
                      height: 35,
                      child: ElevatedButton(
                        style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all(
                                Theme.of(context).colorScheme.primary)),
                        onPressed: () {
                          makePhoneCall(shopItem.phoneNumber!.first);
                        },
                        child: Text(
                          LocaleKeys.general_call.tr(),
                          style: context.bodyMedium!.copyWith(
                              color: Theme.of(context).colorScheme.onPrimary),
                        ),
                      ),
                    )
                  ],
                ),
                VerticalSpaceDivider(16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.location_pin),
                    HorizontalSpaceDivider(16),
                    Expanded(
                      child: Text(
                        '${shopItem.address}',
                        style: context.bodyMedium,
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
          // Expanded(
          //     child: Container(
          //   decoration: const BoxDecoration(
          //       color: Colors.grey,
          //       borderRadius: BorderRadius.only(
          //           topLeft: Radius.circular(16),
          //           topRight: Radius.circular(16))),
          //   child: const Center(child: Text("Map Sample")),
          // ))
        ],
      )),
    );
  }
}
