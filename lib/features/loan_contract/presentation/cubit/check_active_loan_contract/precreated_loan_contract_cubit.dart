import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_precreate_response.dart';

part 'precreated_loan_contract_state.dart';
part 'precreated_loan_contract_cubit.freezed.dart';

@lazySingleton
class PrecreatedLoanContractCubit extends Cubit<PrecreatedLoanContractState> {
  PrecreatedLoanContractCubit() : super(PrecreatedLoanContractState.initial());
  void setup(List<LoanContractPrecreateMemberData>? memberList) {
    emit(PrecreatedLoanContractState.success(memberList, memberList));
  }

  Future<void> search(String searchKeyword) async {
//    emit(LoanContractDetailState.loading());
    state.maybeWhen(
        success: (memberList, list) {
          var items = memberList!
              .where((element) =>
                  element.mmName!
                      .toLowerCase()
                      .contains(searchKeyword.toLowerCase()) ||
                  element.memberId!
                      .toLowerCase()
                      .contains(searchKeyword.toLowerCase().trim()))
              .toList();

          emit(PrecreatedLoanContractState.searchSuccess(memberList, items));
        },
        searchSuccess: (memberList, list) {
          var items = memberList!
              .where((element) =>
                  element.mmName!
                      .toLowerCase()
                      .contains(searchKeyword.toLowerCase()) ||
                  element.memberId!
                      .toLowerCase()
                      .contains(searchKeyword.toLowerCase().trim()))
              .toList();

          emit(PrecreatedLoanContractState.searchSuccess(memberList, items));
        },
        orElse: () {});
  }

  Future<void> clearSearch() async {
    state.maybeWhen(
        success: (memberList, list) {
          emit(PrecreatedLoanContractState.success(memberList, memberList));
        },
        searchSuccess: (memberList, searchedList) {
          emit(PrecreatedLoanContractState.success(memberList, memberList));
        },
        orElse: () {});
  }
}
