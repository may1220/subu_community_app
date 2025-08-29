// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderDetailModel _$OrderDetailModelFromJson(Map<String, dynamic> json) =>
    OrderDetailModel(
      invoiceList: (json['invoice_list'] as List<dynamic>?)
          ?.map((e) => InvoiceModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalAmount: json['total_amount'] as int?,
      pointPayAmount: json['point_pay_amount'] as int?,
      cashDownAmount: json['cash_down_amount'] as int?,
    );

Map<String, dynamic> _$OrderDetailModelToJson(OrderDetailModel instance) =>
    <String, dynamic>{
      'invoice_list': instance.invoiceList,
      'total_amount': instance.totalAmount,
      'point_pay_amount': instance.pointPayAmount,
      'cash_down_amount': instance.cashDownAmount,
    };

OrderDetailResponsePayloadModel _$OrderDetailResponsePayloadModelFromJson(
        Map<String, dynamic> json) =>
    OrderDetailResponsePayloadModel(
      data: OrderDetailModel.fromJson(json['data'] as Map<String, dynamic>),
      metadata: json['metadata'] == null
          ? null
          : MetadataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderDetailResponsePayloadModelToJson(
        OrderDetailResponsePayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

OrderDetailResponseModel _$OrderDetailResponseModelFromJson(
        Map<String, dynamic> json) =>
    OrderDetailResponseModel(
      json['status'] as String?,
      json['status_code'] as int?,
      json['errors'] == null
          ? null
          : ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      json['payload'] == null
          ? null
          : OrderDetailResponsePayloadModel.fromJson(
              json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderDetailResponseModelToJson(
        OrderDetailResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.payload,
    };
