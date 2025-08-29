import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/deposit_contract/data/models/request_model/contract_request_model.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_list.dart';
import 'package:vshop/features/loan_contract/domain/usecases/loan_contract_usecase.dart';

part 'loan_contract_state.dart';

@injectable
class LoanContractCubit extends Cubit<LoanContractState> {
  final GetLoanContractList getLoanContractList;
  LoanContractCubit(this.getLoanContractList)
      : super(const LoanContractState(status: LoanContractStatus.initial));

  int _pageSize = 10;
  Future<void> getLoanList() async {
    emit(const LoanContractState(status: LoanContractStatus.loading));
    var param = ContractRequestModel(pageNo: 1, pageSize: _pageSize);
    var result = await getLoanContractList.call(param);
    result.fold(
        (l) => emit(
            LoanContractState(status: LoanContractStatus.failure, failure: l)),
        (r) => emit(LoanContractState(
            status: LoanContractStatus.success,
            hasReachedMax: r.payload.metadata!.totalPages ==
                r.payload.metadata!.currentPage,
            currentPage: r.payload.metadata == null
                ? null
                : r.payload.metadata!.currentPage!,
            loanList: r.payload.data)));
  }

  Future<void> loadMore() async {
    if (state.hasReachedMax ?? false) return;

    var param = ContractRequestModel(
        pageNo: (state.currentPage ?? 1) + 1, pageSize: _pageSize);
    var result = await getLoanContractList.call(param);
    result.fold(
        (l) => emit(
            LoanContractState(status: LoanContractStatus.failure, failure: l)),
        (r) => emit(state.copyWith(
            status: LoanContractStatus.success,
            hasReachedMax: r.payload.metadata!.totalPages ==
                r.payload.metadata!.currentPage,
            currentPage: r.payload.data.isNotEmpty
                ? (r.payload.metadata == null
                    ? null
                    : r.payload.metadata!.currentPage!)
                : state.currentPage,
            loanList: state.loanList == null
                ? r.payload.data
                : List.of(state.loanList!)
              ..addAll(r.payload.data))));
  }
}
