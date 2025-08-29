import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/invoice/data/models/member_profile_model.dart';
import '../../../app/data/models/errors_model.dart';
import '../../../app/data/models/metadata_model.dart';
import '../../domain/entities/cart_product.dart';
import '../../domain/entities/invoice_detail.dart';
part 'invoice_detail_model.g.dart';

@JsonSerializable()
class InvoiceDetailModel extends InvoiceDetail {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: 'invoice_id')
  final String invoiceId;
  @JsonKey(name: 'status')
  final String status;
  @JsonKey(name: 'is_settled')
  final bool isSettled;
  @JsonKey(name: 'member')
  final MemberProfileModel member;
  @JsonKey(name: 'total_amount')
  final int totalAmount;
  @JsonKey(name: 'point_pay_amount')
  final int pointPayAmount;
  @JsonKey(name: 'cash_down_amount')
  final int cashDownAmount;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'product_list_data')
  final List<CartProduct> productListData;

  factory InvoiceDetailModel.fromJson(Map<String, dynamic> json) =>
      _$InvoiceDetailModelFromJson(json);

  InvoiceDetailModel(
      this.id,
      this.invoiceId,
      this.isSettled,
      this.member,
      this.status,
      this.totalAmount,
      this.pointPayAmount,
      this.cashDownAmount,
      this.createdAt,
      this.productListData);

  Map<String, dynamic> toJson() => _$InvoiceDetailModelToJson(this);
}

@JsonSerializable()
class InvoiceDetailPayloadModel {
  @JsonKey(name: 'data')
  final InvoiceDetailModel data;
  @JsonKey(name: 'metadata')
  final MetadataModel? metadata;

  InvoiceDetailPayloadModel(this.data, this.metadata);

  factory InvoiceDetailPayloadModel.fromJson(Map<String, dynamic> json) =>
      _$InvoiceDetailPayloadModelFromJson(json);

  Map<String, dynamic> toJson() => _$InvoiceDetailPayloadModelToJson(this);
}

@JsonSerializable()
class InvoiceDetailResponseModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel errors;
  @JsonKey(name: 'payload')
  final InvoiceDetailPayloadModel invoiceListPayload;
  InvoiceDetailResponseModel(
      this.status, this.statusCode, this.errors, this.invoiceListPayload);

  factory InvoiceDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      _$InvoiceDetailResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$InvoiceDetailResponseModelToJson(this);
}
