import 'package:vshop/features/app/data/mapper/mapper.dart';

import '../../../app/domain/entities/metadata.dart';
import '../../data/models/fundreceived_contract_response_model.dart';

class FundReceivedContract {
  final String? id;
  final String? committeeMmName;
  final String? committeeEmName;
  final String? donorName;
  final int? memberCount;
  final int? handoverAmount;
  final int? amountForEachMember;
  final String? handoverDate;
  final String? createdAt;
  final String? transferedBy;
  FundReceivedContract(
      {this.id,
      this.committeeMmName,
      this.committeeEmName,
      this.handoverDate,
      this.donorName,
      this.memberCount,
      this.handoverAmount,
      this.amountForEachMember,
      this.createdAt,
      this.transferedBy});

  factory FundReceivedContract.fromModel(FundReceivedContractModel model) {
    return FundReceivedContract(
      id: model.id,
      committeeMmName: model.committeeMmName,
      committeeEmName: model.committeeEmName,
      handoverDate: model.handoverDate,
      donorName: model.donorName,
      memberCount: model.memberCount,
      handoverAmount: model.handoverAmount,
      amountForEachMember: model.amountForEachMember,
      createdAt: model.createdAt,
      transferedBy: model.transferedBy,
    );
  }
}

class FundReceivedContractListResponse {
  final List<FundReceivedContract> fundReceivedList;
  final Metadata? metadata;

  FundReceivedContractListResponse(
      {required this.fundReceivedList, required this.metadata});
  factory FundReceivedContractListResponse.fromModel(
      FundReceivedContractListResponseModel model) {
    return FundReceivedContractListResponse(
        fundReceivedList: model.payload.data
            .map((e) => FundReceivedContract.fromModel(e))
            .toList(),
        metadata: Mapper.metadataFromModel(model.payload.metadata!));
  }
}
