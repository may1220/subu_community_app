import 'package:json_annotation/json_annotation.dart';
import 'package:vshop/features/app/domain/entities/metadata.dart';

part 'loan_contract_list.g.dart';

@JsonSerializable()
class LoanContract {
  @JsonKey(name: '_id')
  final String? id;
  @JsonKey(name: 'loan_id')
  final String? loanId;
  @JsonKey(name: 'committee_id')
  final String? committeeId;
  @JsonKey(name: 'contract_date')
  final String? contractDate;
  @JsonKey(name: 'pay_back_date')
  final String? payBackDate;
  @JsonKey(name: 'total_members')
  final int? memberCount;
  @JsonKey(name: 'is_closed')
  final bool? isClosed;
  @JsonKey(name: 'lent_credit_point')
  final int? lentCreditPoint;
  @JsonKey(name: 'lost_rate')
  final double? lostRate;
  @JsonKey(name: 'status')
  final String? status;
  @JsonKey(name: 'created_by')
  final String? createdBy;

  LoanContract({
    this.id,
    this.loanId,
    this.committeeId,
    this.contractDate,
    this.payBackDate,
    this.memberCount,
    this.isClosed,
    this.lentCreditPoint,
    this.lostRate,
    this.status,
    this.createdBy,
  });
  factory LoanContract.fromJson(Map<String, dynamic> json) =>
      _$LoanContractFromJson(json);
  Map<String, dynamic> toJson() => _$LoanContractToJson(this);
}

@JsonSerializable()
class LoanContractListPayload {
  final List<LoanContract> data;
  final Metadata? metadata;

  LoanContractListPayload({required this.data, required this.metadata});

  factory LoanContractListPayload.fromJson(Map<String, dynamic> json) =>
      _$LoanContractListPayloadFromJson(json);
  Map<String, dynamic> toJson() => _$LoanContractListPayloadToJson(this);
}

@JsonSerializable()
class LoanContractListResponse {
  final LoanContractListPayload payload;
  LoanContractListResponse(this.payload);

  factory LoanContractListResponse.fromJson(Map<String, dynamic> json) =>
      _$LoanContractListResponseFromJson(json);
  Map<String, dynamic> toJson() => _$LoanContractListResponseToJson(this);
}
