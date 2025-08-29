import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/invoice/domain/entities/cart_product.dart';

import '../../../app/domain/entities/metadata.dart';
part 'invoice_list.g.dart';

@JsonSerializable()
class Invoice {
  final String id, invoiceId, memberId, memberMmName;
  final bool isSettled;
  final int totalAmount;
  final int pointPayamount;
  final int cashDownAmount;
  final String settlementDate;

  final List<CartProduct> productListData;
  factory Invoice.fromJson(Map<String, dynamic> json) =>
      _$InvoiceFromJson(json);

  Invoice({
    required this.id,
    required this.isSettled,
    required this.invoiceId,
    required this.memberId,
    required this.memberMmName,
    required this.totalAmount,
    required this.pointPayamount,
    required this.cashDownAmount,
    required this.settlementDate,
    required this.productListData,
  });
  Map<String, dynamic> toJson() => _$InvoiceToJson(this);
}

@JsonSerializable()
class InvoiceList {
  @JsonKey(name: 'data')
  final List<Invoice> data;
  @JsonKey(name: 'metadata')
  final Metadata? metadata;

  InvoiceList(this.data, this.metadata);

  factory InvoiceList.fromJson(Map<String, dynamic> json) =>
      _$InvoiceListFromJson(json);
  Map<String, dynamic> toJson() => _$InvoiceListToJson(this);
}
