// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderModel _$OrderModelFromJson(Map<String, dynamic> json) => OrderModel(
      json['_id'] as String?,
      json['committee_id'] as String?,
      json['settlement_id'] as String?,
      json['committee_en_name'] as String?,
      json['committee_mm_name'] as String?,
      json['order_date'] as String?,
      json['amount'] as int?,
    );

Map<String, dynamic> _$OrderModelToJson(OrderModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'settlement_id': instance.orderId,
      'committee_en_name': instance.villageEnName,
      'committee_id': instance.committeeId,
      'committee_mm_name': instance.villageMmName,
      'order_date': instance.orderedDate,
      'amount': instance.totalAmount,
    };

OrderResponsePayloadModel _$OrderResponsePayloadModelFromJson(
        Map<String, dynamic> json) =>
    OrderResponsePayloadModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => OrderModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      metadata: json['metadata'] == null
          ? null
          : MetadataModel.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderResponsePayloadModelToJson(
        OrderResponsePayloadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'metadata': instance.metadata,
    };

OrderResponseModel _$OrderResponseModelFromJson(Map<String, dynamic> json) =>
    OrderResponseModel(
      json['status'] as String?,
      json['status_code'] as int?,
      json['errors'] == null
          ? null
          : ErrorsModel.fromJson(json['errors'] as Map<String, dynamic>),
      json['payload'] == null
          ? null
          : OrderResponsePayloadModel.fromJson(
              json['payload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderResponseModelToJson(OrderResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'status_code': instance.statusCode,
      'errors': instance.errors,
      'payload': instance.payload,
    };
