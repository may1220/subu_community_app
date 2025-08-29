import 'package:vshop/core/utils/core_mapper.dart';
import 'package:vshop/features/app/data/mapper/mapper.dart';
import 'package:vshop/features/deposit_contract/data/models/deposit_contract_response_model.dart';
import 'package:vshop/features/deposit_contract/domain/entities/deposit_contract_response.dart';

class DepositContractListMapper
    implements
        CoreMapper<DepositContractListResponseModel,
            DepositContractListResponse> {
  @override
  DepositContractListResponse mapToDomain(
      DepositContractListResponseModel model) {
    return DepositContractListResponse(
        DepositContractListPayloadMapper().mapToDomain(model.payload));
  }

  @override
  DepositContractListResponseModel mapToModel(
      DepositContractListResponse domain) {
    // TODO: implement mapToModel
    throw UnimplementedError();
  }
}

class DepositContractListPayloadMapper
    implements
        CoreMapper<DepositContractListPayloadModel,
            DepositContractListPayload> {
  @override
  DepositContractListPayload mapToDomain(
      DepositContractListPayloadModel model) {
    return DepositContractListPayload(
        data: model.data
            .map((e) => DepositContractMapper().mapToDomain(e))
            .toList(),
        metadata: model.metadata == null
            ? null
            : Mapper.metadataFromModel(model.metadata!));
  }

  @override
  DepositContractListPayloadModel mapToModel(
      DepositContractListPayload domain) {
    // TODO: implement mapToModel
    throw UnimplementedError();
  }
}

class DepositContractMapper
    implements CoreMapper<DepositContractModel, DepositContract> {
  @override
  DepositContract mapToDomain(DepositContractModel model) {
    return DepositContract(
        id: model.id,
        cashAmount: model.cashAmount,
        creditPoint: model.crediPoint,
        exchangeRate: model.exchangeRate,
        depositDate: model.depositDate,
        nextDepositDate: model.nextDepositDate,
        cashCollectionDate: model.cashCollectionDate,
        status: model.status,
        depositId: model.depositId,
        mmOfficeName: model.mmOfficeName,
        enOfficeName: model.enOfficeName,
        mmVillageName: model.mmVillageName,
        enVillageName: model.enVillageName,
        accountantName: model.accountantName);
  }

  @override
  DepositContractModel mapToModel(DepositContract domain) {
    // TODO: implement mapToModel
    throw UnimplementedError();
  }
}
