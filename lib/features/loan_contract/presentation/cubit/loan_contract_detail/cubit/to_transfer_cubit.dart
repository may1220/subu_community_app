import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/loan_contract/data/models/request/loan_contract_detail_request_model.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_detail.dart';
import 'package:vshop/features/loan_contract/domain/usecases/loan_contract_usecase.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/header_panel_cubit.dart';

part 'to_transfer_state.dart';
part 'to_transfer_cubit.freezed.dart';

String toTransfer = 'to transfer';

@injectable
class ToTransferCubit extends Cubit<ToTransferState> {
  final GetLoanContractDetail getLoanDetail;
  final HeaderPanelCubit headerPanelCubit;

  ToTransferCubit(this.getLoanDetail, this.headerPanelCubit)
      : super(const ToTransferState.initial());

  //to transfer loan contract detail
  Future<void> toTransferLoanDetail(String loanId) async {
    LoanContractDetailRequestModel requestModel =
        LoanContractDetailRequestModel(loanId: loanId, filter: toTransfer);
    await getDetail(requestModel);
  }

  Future<void> getDetail(LoanContractDetailRequestModel requestModel) async {
    emit(const ToTransferState.loading());
    var result = await getLoanDetail.call(requestModel);
    result.fold((l) => emit(ToTransferState.error(l)), (data) {
      headerPanelCubit.setHeaderPanelData(
        refID: data.refId,
        contractDate: data.createdAt,
        paybackDate: data.cashCollectionDate,
        membersCount: data.totalMembers,
        toTransferCount: data.count?.toTransferCount,
        toCollectCount: data.count?.toCollectCount,
        paidCount: data.count?.paidCount,
      );
      emit(ToTransferState.success(data, data.contractDetail));
    });
  }

  Future<void> search(String searchKeyword) async {
//    emit(LoanContractDetailState.loading());
    state.maybeWhen(
        success: (value, list) {
          var item = value.contractDetail!
              .where((element) =>
                  element.member!.mmMemberName
                      .toLowerCase()
                      .contains(searchKeyword.toLowerCase()) ||
                  element.member!.memberId
                      .toLowerCase()
                      .contains(searchKeyword.toLowerCase().trim()))
              .toList();

          emit(ToTransferState.searchSuccess(value, item));
        },
        searchSuccess: (value, list) {
          var item = value.contractDetail!
              .where((element) =>
                  element.member!.mmMemberName
                      .toLowerCase()
                      .contains(searchKeyword.toLowerCase()) ||
                  element.member!.memberId
                      .toLowerCase()
                      .contains(searchKeyword.toLowerCase().trim()))
              .toList();

          emit(ToTransferState.searchSuccess(value, item));
        },
        orElse: () {});
  }

  Future<void> clearSearch() async {
    state.maybeWhen(
        success: (value, list) {
          emit(ToTransferState.success(value, value.contractDetail));
        },
        searchSuccess: (value, list) {
          emit(ToTransferState.success(value, value.contractDetail));
        },
        orElse: () {});
  }
}
