// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Invoice _$InvoiceFromJson(Map<String, dynamic> json) => Invoice(
      id: json['id'] as String,
      isSettled: json['isSettled'] as bool,
      invoiceId: json['invoiceId'] as String,
      memberId: json['memberId'] as String,
      memberMmName: json['memberMmName'] as String,
      totalAmount: json['totalAmount'] as int,
      pointPayamount: json['pointPayamount'] as int,
      cashDownAmount: json['cashDownAmount'] as int,
      settlementDate: json['settlementDate'] as String,
      productListData: (json['productListData'] as List<dynamic>)
          .map((e) => CartProduct.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$InvoiceToJson(Invoice instance) => <String, dynamic>{
      'id': instance.id,
      'invoiceId': instance.invoiceId,
      'memberId': instance.memberId,
      'memberMmName': instance.memberMmName,
      'isSettled': instance.isSettled,
      'totalAmount': instance.totalAmount,
      'pointPayamount': instance.pointPayamount,
      'cashDownAmount': instance.cashDownAmount,
      'settlementDate': instance.settlementDate,
      'productListData': instance.productListData,
    };

InvoiceList _$InvoiceListFromJson(Map<String, dynamic> json) => InvoiceList(
      (json['data'] as List<dynamic>)
          .map((e) => Invoice.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['metadata'] == null
          ? null
          : Metadata.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$InvoiceListToJson(InvoiceList instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };
