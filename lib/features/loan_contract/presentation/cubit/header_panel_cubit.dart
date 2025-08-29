import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'header_panel_state.dart';

@lazySingleton
class HeaderPanelCubit extends Cubit<HeaderPanelState> {
  HeaderPanelCubit() : super(HeaderPanelState());
  void setHeaderPanelData(
      {required String? refID,
      required String? contractDate,
      required String? paybackDate,
      required int? membersCount,
      required int? toTransferCount,
      required int? toCollectCount,
      required int? paidCount}) {
    emit(HeaderPanelState(
        refID: refID,
        contractDate: contractDate,
        paybackDate: paybackDate,
        membersCount: '$membersCount',
        toTransferCount: toTransferCount,
        toCollectCount: toCollectCount,
        paidCount: paidCount));
  }
}
