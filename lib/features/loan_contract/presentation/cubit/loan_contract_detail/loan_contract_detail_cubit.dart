import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/loan_contract/data/models/request/loan_contract_detail_request_model.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_detail.dart';
import 'package:vshop/features/loan_contract/domain/usecases/loan_contract_usecase.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/header_panel_cubit.dart';

part 'loan_contract_detail_state.dart';
part 'loan_contract_detail_cubit.freezed.dart';

class LoanDetailTab {
  static String toTransfer = 'to transfer';
  static String toCollect = 'to collect';
  static String paid = 'paid';
}

@injectable
class LoanContractDetailCubit extends Cubit<LoanContractDetailState> {
  final GetLoanContractDetail getLoanDetail;

  LoanContractDetailCubit(
    this.getLoanDetail,
  ) : super(const LoanContractDetailState.initial());

  //to transfer loan contract detail
  // Future<void> toTransferLoanDetail(String loanId, BuildContext context) async {
  //   LoanContractDetailRequestModel requestModel =
  //       LoanContractDetailRequestModel(
  //           loanId: loanId, filter: LoanDetailTab.toTransfer);
  //   await getDetail(requestModel, context);
  // }

  // //to collect loan contract detail
  // Future<void> toCollectLoanDetail(String loanId, BuildContext context) async {
  //   LoanContractDetailRequestModel requestModel =
  //       LoanContractDetailRequestModel(
  //           loanId: loanId, filter: LoanDetailTab.toCollect);
  //   await getDetail(requestModel, context);
  // }

  //paid loan contract detail
  // Future<void> paidLoanDetail(String loanId, BuildContext context) async {
  //   LoanContractDetailRequestModel requestModel =
  //       LoanContractDetailRequestModel(
  //           loanId: loanId, filter: LoanDetailTab.paid);
  //   await getDetail(requestModel, context);
  // }

  //close loan contract detail
  Future<void> getLoanContractDetail(
      String loanId, BuildContext context) async {
    LoanContractDetailRequestModel requestModel =
        LoanContractDetailRequestModel(loanId: loanId);
    await getDetail(requestModel, context);
  }

  Future<void> getDetail(
      LoanContractDetailRequestModel requestModel, BuildContext context) async {
    emit(const LoanContractDetailState.loading());
    var result = await getLoanDetail.call(requestModel);
    result.fold((l) => emit(LoanContractDetailState.error(l)), (data) {
      context.read<HeaderPanelCubit>().setHeaderPanelData(
            refID: data.refId,
            contractDate: data.createdAt,
            paybackDate: data.cashCollectionDate,
            membersCount: data.totalMembers,
            toTransferCount: data.count?.toTransferCount,
            toCollectCount: data.count?.toCollectCount,
            paidCount: data.count?.paidCount,
          );
      emit(LoanContractDetailState.success(data, data.contractDetail));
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

          emit(LoanContractDetailState.searchSuccess(value, item));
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

          emit(LoanContractDetailState.searchSuccess(value, item));
        },
        orElse: () {});
  }

  Future<void> clearSearch() async {
    state.maybeWhen(
        success: (value, list) {
          emit(LoanContractDetailState.success(value, value.contractDetail));
        },
        searchSuccess: (value, list) {
          emit(LoanContractDetailState.success(value, value.contractDetail));
        },
        orElse: () {});
  }
}
