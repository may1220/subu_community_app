import 'package:vshop/features/invoice/domain/entities/invoice_list.dart';

class OrderDetailEntity {
  final List<Invoice>? invoiceList;
  final int? totalAmount;
  final int? pointPayAmount;
  final int? cashDownAmount;

  OrderDetailEntity(
      {this.invoiceList,
      this.totalAmount,
      this.pointPayAmount,
      this.cashDownAmount});
}
