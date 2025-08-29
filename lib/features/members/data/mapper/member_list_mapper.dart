import 'package:vshop/features/app/data/mapper/mapper.dart';
import 'package:vshop/features/members/data/models/members_list_model.dart';
import 'package:vshop/features/members/domain/entities/member_list.dart';

import '../models/position_model.dart';

class MemberListMapper {
  static MembersList fromModel(MembersListModel membersListModel) {
    return MembersList(
        membersListModel.status,
        membersListModel.statusCode,
        Mapper.errorFromModel(membersListModel.errors),
        membersListModel.payload == null
            ? null
            : PayloadMappper.fromModel(membersListModel.payload!));
  }
}

class PayloadMappper {
  static MemberListPayload fromModel(MemberListPayloadModel payloadModel) {
    return MemberListPayload(
        data: payloadModel.data
            .map((e) => MemberDataMapper.fromModel(e))
            .toList(),
        metadata: payloadModel.metadata == null
            ? null
            : Mapper.metadataFromModel(payloadModel.metadata!));
  }
}

class FarmTypeMapper {
  static FarmType fromModel(FarmTypeModel model) {
    return FarmType(model.id, model.name);
  }
}

class PositionMapper {
  static Position fromModel(PositionModel model) {
    return Position(id: model.id, mmName: model.mmName, enName: model.enName);
  }
}

class MemberDataMapper {
  static MemberData fromModel(MemberDataModel memberDataModel) {
    return MemberData(
        id: memberDataModel.id,
        nrcNo: memberDataModel.nrcNo,
        farmType: memberDataModel.farmType == null
            ? null
            : FarmTypeMapper.fromModel(memberDataModel.farmType!),
        createdAt: memberDataModel.createdAt,
        memberId: memberDataModel.memberId,
        mmName: memberDataModel.mmName,
        phoneNo: memberDataModel.phoneNo,
        profileImagePath: memberDataModel.profileUrl,
        status: memberDataModel.status,
        coinAmount: memberDataModel.pointTotal,
        position: PositionMapper.fromModel(memberDataModel.position));
  }
}
