import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/data/models/errors_model.dart';
import 'package:vshop/features/app/data/models/metadata_model.dart';

part 'fundreceived_contract_response_model.g.dart';

@JsonSerializable()
class FundReceivedContractModel {
  @JsonKey(name: 'ref_id')
  final String? id;
  @JsonKey(name: 'committee_mm_name')
  final String? committeeMmName;
  @JsonKey(name: 'committee_en_name')
  final String? committeeEmName;
  @JsonKey(name: 'donor_name')
  final String? donorName;

  @JsonKey(name: 'member_count')
  final int? memberCount;
  @JsonKey(name: 'handover_amount')
  final int? handoverAmount;
  @JsonKey(name: 'amount_for_each_member')
  final int? amountForEachMember;

  @JsonKey(name: 'handover_date')
  final String? handoverDate;

  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'transfered_by')
  final String? transferedBy;

  factory FundReceivedContractModel.fromJson(Map<String, dynamic> json) =>
      _$FundReceivedContractModelFromJson(json);

  FundReceivedContractModel(
      {required this.id,
      required this.committeeMmName,
      required this.committeeEmName,
      required this.donorName,
      required this.memberCount,
      required this.handoverAmount,
      required this.amountForEachMember,
      required this.handoverDate,
      required this.createdAt,
      required this.transferedBy});
  Map<String, dynamic> toJson() => _$FundReceivedContractModelToJson(this);
}

@JsonSerializable()
class FundReceivedListPayloadModel {
  @JsonKey(name: 'data')
  final List<FundReceivedContractModel> data;
  @JsonKey(name: 'metadata')
  final MetadataModel? metadata;

  FundReceivedListPayloadModel({required this.data, required this.metadata});

  factory FundReceivedListPayloadModel.fromJson(Map<String, dynamic> json) =>
      _$FundReceivedListPayloadModelFromJson(json);
  Map<String, dynamic> toJson() => _$FundReceivedListPayloadModelToJson(this);
}

@JsonSerializable()
class FundReceivedContractListResponseModel {
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  @JsonKey(name: 'errors')
  final ErrorsModel errors;
  @JsonKey(name: 'payload')
  final FundReceivedListPayloadModel payload;
  FundReceivedContractListResponseModel(
      this.status, this.statusCode, this.errors, this.payload);

  factory FundReceivedContractListResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$FundReceivedContractListResponseModelFromJson(json);
  Map<String, dynamic> toJson() =>
      _$FundReceivedContractListResponseModelToJson(this);
}
