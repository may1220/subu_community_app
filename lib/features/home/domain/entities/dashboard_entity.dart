class DashboardDeposit {
  final int? depositCount;
  final String? nextDepositDate;

  DashboardDeposit({this.depositCount, this.nextDepositDate});
}

class DashboardLoan {
  final double? lostRate;
  final String? cashCollectionDate;
  final String? loanContractId;

  DashboardLoan({this.lostRate, this.cashCollectionDate, this.loanContractId});
}

class DashboardMember {
  final int? total;
  final int? active;
  final int? inactive;
  final int? unverified;
  final int? male;
  final int? female;

  DashboardMember(
      {this.total,
      this.active,
      this.inactive,
      this.unverified,
      this.male,
      this.female});
}

class DonorObject {
  final dynamic? amount;
  final String? donorName;
  final String? donorId;
  DonorObject({this.amount, this.donorId, this.donorName});
}

class DashboardFinance {
  final String? id;
  final List<DonorObject>? pointAmount;
  final List<DonorObject>? cashAmount;
  final List<DonorObject>? fundedAmount;
  final List<DonorObject>? currentAmount;
  final List<DonorObject>? arFromFarmer;
  final List<DonorObject>? farmerPoint;
  final List<DonorObject>? memberPoints;
  final double? lostRate;

  final int? cashTotal;
  final int? pointTotal;
  final int? fundedTotal;
  final int? currentTotal;
  final int? arFromFarmerTotal;
  final int? memberPointsTotal;

  DashboardFinance({
    this.id,
    this.pointAmount,
    this.cashTotal,
    this.pointTotal,
    this.memberPoints,
    this.memberPointsTotal,
    this.fundedTotal,
    this.fundedAmount,
    this.cashAmount,
    this.lostRate,
    this.currentAmount,
    this.arFromFarmer,
    this.farmerPoint,
    this.currentTotal,
    this.arFromFarmerTotal,
  });
}

class CommitteeInfoEntity {
  final String? mmName;
  final String? enName;
  final String? phoneNo;
  CommitteeInfoEntity({this.enName, this.mmName, this.phoneNo});
}

class DashboardEntity {
  final DashboardFinance? finance;
  final DashboardMember? member;
  final DashboardDeposit? deposit;
  final DashboardLoan? loan;
  final bool? isTimeToCollectCash;
  final int? allCommitteeMemberPoint;
  final int? allCommitteeMemberAR;
  final String? csPhoneNo;
  final CommitteeInfoEntity? committeeInfoEntity;

  DashboardEntity(
      {this.finance,
      this.member,
      this.deposit,
      this.loan,
      this.isTimeToCollectCash,
      this.allCommitteeMemberPoint,
      this.allCommitteeMemberAR,
      this.csPhoneNo,
      this.committeeInfoEntity});
}
