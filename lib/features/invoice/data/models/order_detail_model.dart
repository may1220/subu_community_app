import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../app/data/models/errors_model.dart';
import '../../../app/data/models/metadata_model.dart';
import '../../domain/entities/order_detail.dart';
import 'invoice_list_model.dart';

part 'order_detail_model.g.dart';

@JsonSerializable()
class OrderDetailModel extends OrderDetailEntity {
  @JsonKey(name: 'invoice_list')
  final List<InvoiceModel>? invoiceList;
  @JsonKey(name: 'total_amount')
  final int? totalAmount;
  @JsonKey(name: 'point_pay_amount')
  final int? pointPayAmount;
  @JsonKey(name: 'cash_down_amount')
  final int? cashDownAmount;

  factory OrderDetailModel.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailModelFromJson(json);

  OrderDetailModel(
      {this.invoiceList,
      this.totalAmount,
      this.pointPayAmount,
      this.cashDownAmount})
      : super(
            invoiceList: invoiceList,
            cashDownAmount: cashDownAmount,
            pointPayAmount: pointPayAmount,
            totalAmount: totalAmount);

  Map<String, dynamic> toJson() => _$OrderDetailModelToJson(this);
}

@JsonSerializable()
class OrderDetailResponsePayloadModel {
  @JsonKey(name: 'data')
  final OrderDetailModel data;
  @JsonKey(name: 'metadata')
  final MetadataModel? metadata;

  OrderDetailResponsePayloadModel({required this.data, required this.metadata});

  factory OrderDetailResponsePayloadModel.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailResponsePayloadModelFromJson(json);
  Map<String, dynamic> toJson() =>
      _$OrderDetailResponsePayloadModelToJson(this);
}

@JsonSerializable()
class OrderDetailResponseModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel? errors;
  @JsonKey(name: 'payload')
  final OrderDetailResponsePayloadModel? payload;
  OrderDetailResponseModel(
      this.status, this.statusCode, this.errors, this.payload);

  factory OrderDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailResponseModelFromJson(json);
  Map<String, dynamic> toJson() => _$OrderDetailResponseModelToJson(this);
}
