import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/app/data/models/metadata_model.dart';

part 'deposit_contract_response_model.g.dart';

@JsonSerializable()
class DepositContractModel {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'cash_amount')
  final int? cashAmount;
  @JsonKey(name: 'credit_point')
  final int? crediPoint;
  @JsonKey(name: 'exchange_rate')
  final double? exchangeRate;
  @JsonKey(name: 'deposit_date')
  final String? depositDate;
  @JsonKey(name: 'next_deposit_date')
  final String? nextDepositDate;
  @JsonKey(name: 'cash_collection_date')
  final String? cashCollectionDate;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'deposit_id')
  final String? depositId;
  @JsonKey(name: 'mm_committee_name')
  final String? mmVillageName;
  @JsonKey(name: 'en_committee_name')
  final String? enVillageName;
  @JsonKey(name: 'mm_office_name')
  final String? mmOfficeName;
  @JsonKey(name: 'en_office_name')
  final String? enOfficeName;
  @JsonKey(name: 'accountant_name')
  final String? accountantName;

  DepositContractModel(
      {this.id,
      this.cashAmount,
      this.crediPoint,
      this.exchangeRate,
      this.depositDate,
      this.nextDepositDate,
      this.cashCollectionDate,
      this.status,
      this.depositId,
      this.mmVillageName,
      this.enVillageName,
      this.mmOfficeName,
      this.enOfficeName,
      this.accountantName});
  factory DepositContractModel.fromJson(Map<String, dynamic> json) =>
      _$DepositContractModelFromJson(json);
  Map<String, dynamic> toJson() => _$DepositContractModelToJson(this);
}

@JsonSerializable()
class DepositContractListPayloadModel {
  @JsonKey(name: 'data')
  final List<DepositContractModel> data;
  @JsonKey(name: 'metadata')
  final MetadataModel? metadata;

  DepositContractListPayloadModel({required this.data, required this.metadata});

  factory DepositContractListPayloadModel.fromJson(Map<String, dynamic> json) =>
      _$DepositContractListPayloadModelFromJson(json);
  Map<String, dynamic> toJson() =>
      _$DepositContractListPayloadModelToJson(this);
}

@JsonSerializable()
class DepositContractListResponseModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel errors;
  @JsonKey(name: 'payload')
  final DepositContractListPayloadModel payload;
  DepositContractListResponseModel(
      this.status, this.statusCode, this.errors, this.payload);

  factory DepositContractListResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$DepositContractListResponseModelFromJson(json);
  Map<String, dynamic> toJson() =>
      _$DepositContractListResponseModelToJson(this);
}
