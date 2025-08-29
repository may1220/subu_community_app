import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/extension/extensions.dart';
import 'package:vshop/core/extension/string_extension.dart';
import '../../../../../core/widget/error_snack_bar_widget.dart';
import '../../../../core/utils/enum.dart';
import '../../../../core/utils/util.dart';
import '../../../../core/widget/space_divider.dart';
import '../../../../core/widget/theme_button.dart';
import '../../../../core/widget/vshop_appbar.dart';
import '../../../../core/widget/vshop_padding_container.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../lang/locale_keys.g.dart';
import '../cubit/order/detail/order_detail_cubit.dart';
import '../cubit/order/invoice_detail/invoice_detail_cubit.dart';

class InvoiceDetailPage extends StatelessWidget {
  final String invoiceId;
  const InvoiceDetailPage({super.key, required this.invoiceId});

  @override
  Widget build(BuildContext context) {
    context.read<InvoiceDetailCubit>().getInvoiceDetail(invoiceId: invoiceId);

    return BlocBuilder<InvoiceDetailCubit, InvoiceDetailState>(
      builder: (context, state) {
        switch (state.status) {
          case Status.initial:
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );

          case Status.loading:
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          case Status.success:
            var invoiceDetail = state.invoiceDetail!;

            return Scaffold(
                appBar: VShopAppBar(
                  title: Text('${invoiceDetail.invoiceId}',
                      style: context.headline6),
                  type: AppbarType.dialog,
                ),
                body: Center(
                  child: Column(
                    children: [
                      Text(
                        'ကုန်ပစ္စည်းအရောင်းဘောင်ချာ',
                        style: context.titleLarge,
                      ),
                      VerticalSpaceDivider(AppPadding.p8),
                      Text(
                        ' #${invoiceDetail.member!.memberId!} | ${invoiceDetail.member!.mmName} on ${invoiceDetail.createdAt!.toDateTimeFormat(context)}',
                        style: context.bodyMedium,
                      ),
                      VerticalSpaceDivider(34),
                      const VShopCustomPadding(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(child: Text('Name')),
                            SizedBox(
                              width: 200,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                      flex: 1,
                                      child: Align(
                                          alignment: Alignment.centerRight,
                                          child: Text('Unit Price'))),
                                  Flexible(
                                      flex: 1,
                                      child: Center(child: Text('Qty'))),
                                  Flexible(
                                      flex: 1,
                                      child: Align(
                                          alignment: Alignment.centerRight,
                                          child: Text('Amount'))),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: invoiceDetail.productListData!.length,
                        itemBuilder: (context, index) {
                          return VShopCustomPadding(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(invoiceDetail
                                      .productListData![index].productName),
                                ),
                                SizedBox(
                                  width: 200,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        flex: 1,
                                        child: Align(
                                          alignment: Alignment.centerRight,
                                          child: Text(
                                            '${invoiceDetail.productListData![index].unitPrice}',
                                            textAlign: TextAlign.end,
                                          ),
                                        ),
                                      ),
                                      Flexible(
                                        flex: 1,
                                        child: Center(
                                          child: Text(
                                            '${invoiceDetail.productListData![index].qty}',
                                            textAlign: TextAlign.end,
                                          ),
                                        ),
                                      ),
                                      Flexible(
                                        flex: 1,
                                        child: Align(
                                          alignment: Alignment.centerRight,
                                          child: Text(
                                              '${invoiceDetail.productListData![index].totalPrice}'),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      VerticalSpaceDivider(34),
                      VShopCustomPadding(
                          child: Row(
                        children: [
                          invoiceDetail.status == 'draft'
                              ? const SizedBox()
                              : Assets.images.paid.image(width: 100),
                          HorizontalSpaceDivider(16),
                          Expanded(
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        LocaleKeys.general_total.tr(),
                                        style: context.titleMedium,
                                      ),
                                      SizedBox(
                                          child: Text(
                                        '${invoiceDetail.totalAmount}',
                                        style: context.bodyMedium,
                                        textAlign: TextAlign.end,
                                      )),
                                    ],
                                  ),
                                  VerticalSpaceDivider(8),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Paid by card',
                                        style: context.titleMedium,
                                      ),
                                      Text(
                                        '${invoiceDetail.pointPayAmount}',
                                        style: context.bodyMedium,
                                        textAlign: TextAlign.end,
                                      ),
                                    ],
                                  ),
                                  VerticalSpaceDivider(8),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Paid by Cash',
                                        style: context.titleMedium,
                                      ),
                                      SizedBox(
                                          child: Text(
                                        '${invoiceDetail.cashDownAmount}',
                                        textAlign: TextAlign.end,
                                        style: context.bodyMedium,
                                      )),
                                    ],
                                  ),
                                ]),
                          ),
                        ],
                      )),
                      VerticalSpaceDivider(AppPadding.p16),
                    ],
                  ),
                ));
          case Status.error:
            return const Scaffold(
              body: Center(child: Text('Error')),
            );
        }
      },
    );
  }
}
