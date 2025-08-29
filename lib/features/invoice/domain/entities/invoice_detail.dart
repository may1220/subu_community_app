import 'package:vshop/features/invoice/domain/entities/cart_product.dart';
import 'package:vshop/features/invoice/domain/entities/member_profile.dart';

class InvoiceDetail {
  final String? id, invoiceId, orderId, status, createdAt, updatedAt;
  final bool? isSettled;
  final int? totalAmount, pointPayAmount, cashDownAmount;

  final List<CartProduct>? productListData;
  final MemberProfile? member;

  InvoiceDetail(
      {this.id,
      this.isSettled,
      this.invoiceId,
      this.totalAmount,
      this.pointPayAmount,
      this.cashDownAmount,
      this.orderId,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.productListData,
      this.member});
}
