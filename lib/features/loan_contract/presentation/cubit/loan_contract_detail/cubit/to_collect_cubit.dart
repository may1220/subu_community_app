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

part 'to_collect_state.dart';
part 'to_collect_cubit.freezed.dart';

String toCollect = 'to collect';

@injectable
class ToCollectCubit extends Cubit<ToCollectState> {
  final GetLoanContractDetail getLoanDetail;
  final HeaderPanelCubit headerPanelCubit;

  ToCollectCubit(this.getLoanDetail, this.headerPanelCubit)
      : super(const ToCollectState.initial());

  //to transfer loan contract detail
  Future<void> toCollectLoanDetail(String loanId) async {
    LoanContractDetailRequestModel requestModel =
        LoanContractDetailRequestModel(loanId: loanId, filter: toCollect);
    await getDetail(requestModel);
  }

  //close loan contract detail
  // Future<void> getLoanContractDetail(
  //     String loanId, BuildContext context) async {
  //   LoanContractDetailRequestModel requestModel =
  //       LoanContractDetailRequestModel(loanId: loanId);
  //   await getDetail(requestModel, context);
  // }

  Future<void> getDetail(LoanContractDetailRequestModel requestModel) async {
    emit(const ToCollectState.loading());
    var result = await getLoanDetail.call(requestModel);
    result.fold((l) => emit(ToCollectState.error(l)), (data) {
      headerPanelCubit.setHeaderPanelData(
        refID: data.refId,
        contractDate: data.createdAt,
        paybackDate: data.cashCollectionDate,
        membersCount: data.totalMembers,
        toTransferCount: data.count?.toTransferCount,
        toCollectCount: data.count?.toCollectCount,
        paidCount: data.count?.paidCount,
      );
      emit(ToCollectState.success(data, data.contractDetail));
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

          emit(ToCollectState.searchSuccess(value, item));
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

          emit(ToCollectState.searchSuccess(value, item));
        },
        orElse: () {});
  }

  Future<void> clearSearch() async {
    state.maybeWhen(
        success: (value, list) {
          emit(ToCollectState.success(value, value.contractDetail));
        },
        searchSuccess: (value, list) {
          emit(ToCollectState.success(value, value.contractDetail));
        },
        orElse: () {});
  }
}
