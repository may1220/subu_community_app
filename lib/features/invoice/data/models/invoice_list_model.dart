import 'package:json_annotation/json_annotation.dart';

import '../../../app/data/models/errors_model.dart';
import '../../../app/data/models/metadata_model.dart';
import '../../domain/entities/cart_product.dart';
import '../../domain/entities/invoice_list.dart';
part 'invoice_list_model.g.dart';

@JsonSerializable()
class MemberModel {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: 'member_id')
  final String memberId;
  @JsonKey(name: 'mm_name')
  final String mmName;
  MemberModel(
    this.id,
    this.memberId,
    this.mmName,
  );

  factory MemberModel.fromJson(Map<String, dynamic> json) =>
      _$MemberModelFromJson(json);

  Map<String, dynamic> toJson() => _$MemberModelToJson(this);
}

@JsonSerializable()
class InvoiceModel extends Invoice {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: 'invoice_id')
  final String invoiceId;
  @JsonKey(name: 'is_settled')
  final bool isSettled;
  @JsonKey(name: 'member')
  final MemberModel member;
  @JsonKey(name: 'total_amount')
  final int totalAmount;
  @JsonKey(name: 'point_pay_amount')
  final int pointPayamount;
  @JsonKey(name: 'cash_down_amount')
  final int cashDownAmount;
  @JsonKey(name: 'created_at')
  final String settlementDate;
  @JsonKey(name: 'product_list_data')
  final List<CartProduct> productListData;

  factory InvoiceModel.fromJson(Map<String, dynamic> json) =>
      _$InvoiceModelFromJson(json);

  InvoiceModel(
      this.id,
      this.invoiceId,
      this.member,
      this.totalAmount,
      this.isSettled,
      this.pointPayamount,
      this.cashDownAmount,
      this.settlementDate,
      this.productListData)
      : super(
            id: id,
            isSettled: isSettled,
            invoiceId: invoiceId,
            memberId: member.memberId,
            memberMmName: member.mmName,
            totalAmount: totalAmount,
            pointPayamount: pointPayamount,
            cashDownAmount: cashDownAmount,
            settlementDate: settlementDate,
            productListData: productListData);
  Map<String, dynamic> toJson() => _$InvoiceModelToJson(this);
}

@JsonSerializable()
class InvoiceListPayloadModel {
  @JsonKey(name: 'data')
  final List<InvoiceModel> data;
  @JsonKey(name: 'metadata')
  final MetadataModel? metadata;

  InvoiceListPayloadModel(this.data, this.metadata);

  factory InvoiceListPayloadModel.fromJson(Map<String, dynamic> json) =>
      _$InvoiceListPayloadModelFromJson(json);

  Map<String, dynamic> toJson() => _$InvoiceListPayloadModelToJson(this);
}

@JsonSerializable()
class InvoiceListModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel errors;
  @JsonKey(name: 'payload')
  final InvoiceListPayloadModel invoiceListPayload;
  InvoiceListModel(
      this.status, this.statusCode, this.errors, this.invoiceListPayload);

  factory InvoiceListModel.fromJson(Map<String, dynamic> json) =>
      _$InvoiceListModelFromJson(json);

  Map<String, dynamic> toJson() => _$InvoiceListModelToJson(this);
}
