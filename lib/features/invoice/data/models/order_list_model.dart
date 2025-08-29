import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../app/data/models/errors_model.dart';
import '../../../app/data/models/metadata_model.dart';
import '../../domain/entities/order_list.dart';

part 'order_list_model.g.dart';

@JsonSerializable()
class OrderModel extends OrderEntity {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'settlement_id')
  final String? orderId;
  @JsonKey(name: 'committee_en_name')
  final String? villageEnName;

  @JsonKey(name: 'committee_id')
  final String? committeeId;
  @JsonKey(name: 'committee_mm_name')
  final String? villageMmName;
  @JsonKey(name: 'order_date')
  final String? orderedDate;
  @JsonKey(name: 'amount')
  final int? totalAmount;

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);

  OrderModel(this.id, this.committeeId, this.orderId, this.villageEnName,
      this.villageMmName, this.orderedDate, this.totalAmount)
      : super(
            id: id,
            orderId: orderId,
            committeeId: committeeId,
            villageMmName: villageMmName,
            villageEnName: villageEnName,
            orderedDate: orderedDate,
            totalAmount: totalAmount);

  Map<String, dynamic> toJson() => _$OrderModelToJson(this);
}

@JsonSerializable()
class OrderResponsePayloadModel {
  @JsonKey(name: 'data')
  final List<OrderModel> data;
  @JsonKey(name: 'metadata')
  final MetadataModel? metadata;

  OrderResponsePayloadModel({required this.data, required this.metadata});

  factory OrderResponsePayloadModel.fromJson(Map<String, dynamic> json) =>
      _$OrderResponsePayloadModelFromJson(json);
  Map<String, dynamic> toJson() => _$OrderResponsePayloadModelToJson(this);
}

@JsonSerializable()
class OrderResponseModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel? errors;
  @JsonKey(name: 'payload')
  final OrderResponsePayloadModel? payload;
  OrderResponseModel(this.status, this.statusCode, this.errors, this.payload);

  factory OrderResponseModel.fromJson(Map<String, dynamic> json) =>
      _$OrderResponseModelFromJson(json);
  Map<String, dynamic> toJson() => _$OrderResponseModelToJson(this);
}
