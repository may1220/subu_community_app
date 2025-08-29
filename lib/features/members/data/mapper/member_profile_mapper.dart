import 'package:vshop/features/members/domain/entities/member_profile.dart';
import 'package:vshop/features/members/member.dart';

class MemberProfileMapper {
  static MemberProfile fromModel(MemberProfileModel membersListModel) {
    MemberProfileDetailModel memberData =
        membersListModel.payload!.data.memberDetail;
    MemberProfileFinancialModel? memberFinancialData =
        membersListModel.payload?.data.memberFinancial;
    return MemberProfile(
        id: memberData.id,
        memberId: memberData.memberId,
        farmTypeName: memberData.farmType!.name,
        cropTypeName: memberData.cropType!.name,
        mmName: memberData.mmName,
        gender: memberData.gender,
        dateOfBirth: memberData.dateOfBirth,
        isDisabled: memberData.isDisabled,
        noOfOwnAcre: memberData.ownNoOfArca,
        noOfRentAcre: memberData.rentNoOfArca,
        memberType: memberData.memberType,
        nrcNo: memberData.nrcNo!,
        phoneNo: memberData.phoneNo ?? '--',
        positionEnName: memberData.position!.enName,
        positionMmName: memberData.position!.mmName,
        profileImage: memberData.profileUrl ?? '',
        status: memberData.status!,
        addressEnName:
            '${memberData.region?.enName}, ${memberData.township?.enName}, ${memberData.villageTract?.enName}, ${memberData.village?.enName}',
        addressMmName:
            '${memberData.region?.mmName}, ${memberData.township?.mmName}၊ ${memberData.villageTract?.mmName}၊ ${memberData.village?.mmName}',
        borrowedCreditPoints: memberFinancialData?.memberLoanedAmount,
        usedCreditPoints: memberFinancialData?.totalAR,
        walletBalance: memberFinancialData?.totalPoint,
        contractId: memberFinancialData?.memberLoanModel?.id,
        contractRefId: memberFinancialData?.memberLoanModel?.refId,
        contractDetailId:
            memberFinancialData?.memberLoanModel?.contractDetailModel?.id,
        loanCreatedDate: memberFinancialData?.memberLoanModel?.createdAt,
        loanStatus:
            memberFinancialData?.memberLoanModel?.contractDetailModel?.status,
        paybackDate: memberFinancialData
            ?.memberLoanModel?.contractDetailModel?.paybackDate,
        paybackCash: memberFinancialData
            ?.memberLoanModel?.contractDetailModel?.paybackCashAmount,
        paybackCredit: memberFinancialData
            ?.memberLoanModel?.contractDetailModel?.paybackCreditPoint,
        fatherName: memberData.fatherName);
  }
}
