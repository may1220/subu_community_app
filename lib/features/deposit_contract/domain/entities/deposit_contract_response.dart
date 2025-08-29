import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/domain/entities/metadata.dart';

part 'deposit_contract_response.g.dart';

@JsonSerializable()
class DepositContract {
  final String? id;
  final int? cashAmount;
  final int? creditPoint;
  final double? exchangeRate;
  final String? depositDate;
  final String? nextDepositDate;

  final String? cashCollectionDate;
  final String? status;
  final String? depositId;
  final String? mmVillageName;
  final String? enVillageName;
  final String? mmOfficeName;
  final String? enOfficeName;
  final String? accountantName;

  DepositContract(
      {this.id,
      this.cashAmount,
      this.creditPoint,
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
  factory DepositContract.fromJson(Map<String, dynamic> json) =>
      _$DepositContractFromJson(json);
  Map<String, dynamic> toJson() => _$DepositContractToJson(this);
}

@JsonSerializable()
class DepositContractListPayload {
  final List<DepositContract> data;
  final Metadata? metadata;

  DepositContractListPayload({required this.data, required this.metadata});

  factory DepositContractListPayload.fromJson(Map<String, dynamic> json) =>
      _$DepositContractListPayloadFromJson(json);
  Map<String, dynamic> toJson() => _$DepositContractListPayloadToJson(this);
}

@JsonSerializable()
class DepositContractListResponse {
  final DepositContractListPayload payload;
  DepositContractListResponse(this.payload);

  factory DepositContractListResponse.fromJson(Map<String, dynamic> json) =>
      _$DepositContractListResponseFromJson(json);
  Map<String, dynamic> toJson() => _$DepositContractListResponseToJson(this);
}
