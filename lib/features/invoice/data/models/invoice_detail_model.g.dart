// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InvoiceDetailModel _$InvoiceDetailModelFromJson(Map<String, dynamic> json) =>
    InvoiceDetailModel(
      json['_id'] as String,
      json['invoice_id'] as String,
      json['is_settled'] as bool,
      MemberProfileModel.fromJson(json['member'] as Map<String, dynamic>),
      json['status'] as String,
      json['total_amount'] as int,
      json['point_pay_amount'] as int,
      json['cash_down_amount'] as int,
      json['created_at'] as String,
      (json['product_list_data'] as List<dynamic>)
          .map((e) => CartProduct.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$InvoiceDetailModelToJson(InvoiceDetailModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'invoice_id': instance.invoiceId,
      'status': instance.status,
      'is_settled': instance.isSettled,
      'member': instance.member,
      'total_amount': instance.totalAmount,
      'point_pay_amount': instance.pointPayAmount,
      'cash_down_amount': instance.cashDownAmount,
      'created_at': instance.createdAt,
      'product_list_data': instance.productListData,
    };

InvoiceDetailPayloadModel _$InvoiceDetailPayloadModelFromJson(
        Map<String, dynamic> json) =>
    InvoiceDetailPayloadModel(
      InvoiceDetailModel.fromJson(json['data'] as Map<String, dynamic>),
      json['metadata'] == null
          ? null
          : MetadataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$InvoiceDetailPayloadModelToJson(
        InvoiceDetailPayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

InvoiceDetailResponseModel _$InvoiceDetailResponseModelFromJson(
        Map<String, dynamic> json) =>
    InvoiceDetailResponseModel(
      json['status'] as String?,
      json['status_code'] as int?,
      ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      InvoiceDetailPayloadModel.fromJson(
          json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$InvoiceDetailResponseModelToJson(
        InvoiceDetailResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.invoiceListPayload,
    };
