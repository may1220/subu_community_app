part of 'header_panel_cubit.dart';

class HeaderPanelState {
  final String? refID;
  final String? contractDate;
  final String? paybackDate;
  final String? membersCount;
  final int? toTransferCount;
  final int? toCollectCount;
  final int? paidCount;

  HeaderPanelState(
      {this.refID,
      this.contractDate,
      this.paybackDate,
      this.membersCount,
      this.toTransferCount,
      this.toCollectCount,
      this.paidCount});
}
