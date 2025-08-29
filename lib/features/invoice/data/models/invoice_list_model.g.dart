// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MemberModel _$MemberModelFromJson(Map<String, dynamic> json) => MemberModel(
      json['_id'] as String,
      json['member_id'] as String,
      json['mm_name'] as String,
    );

Map<String, dynamic> _$MemberModelToJson(MemberModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'member_id': instance.memberId,
      'mm_name': instance.mmName,
    };

InvoiceModel _$InvoiceModelFromJson(Map<String, dynamic> json) => InvoiceModel(
      json['_id'] as String,
      json['invoice_id'] as String,
      MemberModel.fromJson(json['member'] as Map<String, dynamic>),
      json['total_amount'] as int,
      json['is_settled'] as bool,
      json['point_pay_amount'] as int,
      json['cash_down_amount'] as int,
      json['created_at'] as String,
      (json['product_list_data'] as List<dynamic>)
          .map((e) => CartProduct.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$InvoiceModelToJson(InvoiceModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'invoice_id': instance.invoiceId,
      'is_settled': instance.isSettled,
      'member': instance.member,
      'total_amount': instance.totalAmount,
      'point_pay_amount': instance.pointPayamount,
      'cash_down_amount': instance.cashDownAmount,
      'created_at': instance.settlementDate,
      'product_list_data': instance.productListData,
    };

InvoiceListPayloadModel _$InvoiceListPayloadModelFromJson(
        Map<String, dynamic> json) =>
    InvoiceListPayloadModel(
      (json['data'] as List<dynamic>)
          .map((e) => InvoiceModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['metadata'] == null
          ? null
          : MetadataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$InvoiceListPayloadModelToJson(
        InvoiceListPayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

InvoiceListModel _$InvoiceListModelFromJson(Map<String, dynamic> json) =>
    InvoiceListModel(
      json['status'] as String?,
      json['status_code'] as int?,
      ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      InvoiceListPayloadModel.fromJson(json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$InvoiceListModelToJson(InvoiceListModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.invoiceListPayload,
    };
