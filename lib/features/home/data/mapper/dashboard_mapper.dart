import 'package:vshop/core/utils/core_mapper.dart';
import 'package:vshop/features/home/data/models/dashboard_model.dart';
import 'package:vshop/features/home/domain/entities/dashboard_entity.dart';

class DashboardMapper implements CoreMapper<DashboardModel, DashboardEntity> {
  @override
  DashboardEntity mapToDomain(DashboardModel model) {
    return DashboardEntity(
        finance: DashboardFinance(
            cashTotal: model.payload?.data?.committeeFinance?.cashTotal,
            pointTotal: model.payload?.data?.committeeFinance?.pointTotal,
            fundedTotal: model.payload?.data?.committeeFinance?.fundedTotal,
            currentTotal: model.payload?.data?.committeeFinance?.currentTotal,
            arFromFarmerTotal:
                model.payload?.data?.committeeFinance?.arFromFarmerTotal,
            memberPointsTotal:
                model.payload?.data?.committeeFinance?.memberPointsTotal,
            cashAmount: model.payload?.data?.committeeFinance?.cashAmount
                ?.map((donor) => DonorObject(
                    amount: donor.amount,
                    donorId: donor.donorId,
                    donorName: donor.donorName))
                .toList(),
            currentAmount: model.payload?.data?.committeeFinance?.currentAmount
                ?.map((donor) => DonorObject(
                    amount: donor.amount,
                    donorId: donor.donorId,
                    donorName: donor.donorName))
                .toList(),
            arFromFarmer: model.payload?.data?.committeeFinance?.arFromFarmer
                ?.map((donor) => DonorObject(
                    amount: donor.amount,
                    donorId: donor.donorId,
                    donorName: donor.donorName))
                .toList(),
            pointAmount: model.payload?.data?.committeeFinance?.pointAmount
                ?.map((donor) => DonorObject(
                    amount: donor.amount,
                    donorId: donor.donorId,
                    donorName: donor.donorName))
                .toList(),
            fundedAmount: model.payload?.data?.committeeFinance?.fundedAmount
                ?.map((donor) => DonorObject(
                    amount: donor.amount,
                    donorId: donor.donorId,
                    donorName: donor.donorName))
                .toList(),
            memberPoints: model.payload?.data?.committeeFinance?.memberPoints
                ?.map((donor) => DonorObject(
                    amount: donor.amount,
                    donorId: donor.donorId,
                    donorName: donor.donorName))
                .toList(),
            lostRate: model.payload?.data?.committeeFinance?.lostRate),
        member: DashboardMember(
          total: model.payload?.data?.committeeMember?.total,
          active: model.payload?.data?.committeeMember?.active,
          inactive: model.payload?.data?.committeeMember?.inactive,
          unverified: model.payload?.data?.committeeMember?.unverified,
          male: model.payload?.data?.committeeMember?.male,
          female: model.payload?.data?.committeeMember?.female,
        ),
        deposit: DashboardDeposit(
            depositCount: model.payload?.data?.deposit?.depositCount,
            nextDepositDate:
                model.payload?.data?.deposit?.lastDeposit?.nextDepositDate),
        loan: DashboardLoan(
            loanContractId:
                model.payload?.data?.loanContract?.activeLoanContract?.id,
            lostRate: model.payload?.data?.loanContract?.lostRatePercent,
            cashCollectionDate: model.payload?.data?.loanContract
                ?.activeLoanContract?.cashCollectionDate),
        isTimeToCollectCash: model.payload?.data?.isTimeToCollectCash,
        allCommitteeMemberPoint: model.payload?.data?.allCommitteeMemberPoint,
        allCommitteeMemberAR: model.payload?.data?.allCommitteeMemberAR,
        csPhoneNo: model.payload?.data?.csPhoneNo,
        committeeInfoEntity: CommitteeInfoEntity(
            enName: model.payload?.data?.committeeInfo?.enName,
            mmName: model.payload?.data?.committeeInfo?.mmName,
            phoneNo: model.payload?.data?.committeeInfo?.phoneNo));
  }

  @override
  DashboardModel mapToModel(DashboardEntity domain) {
    // TODO: implement mapToModel
    throw UnimplementedError();
  }
}
