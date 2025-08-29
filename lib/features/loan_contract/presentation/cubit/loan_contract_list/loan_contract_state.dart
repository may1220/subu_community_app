part of 'loan_contract_cubit.dart';

enum LoanContractStatus { initial, loading, success, failure }

class LoanContractState extends Equatable {
  final LoanContractStatus status;
  final List<LoanContract>? loanList;
  final int? currentPage;
  final Failure? failure;
  final bool? hasReachedMax;
  const LoanContractState(
      {required this.status,
      this.loanList,
      this.currentPage,
      this.failure,
      this.hasReachedMax});

  LoanContractState copyWith(
      {LoanContractStatus? status,
      List<LoanContract>? loanList,
      int? currentPage,
      Failure? failure,
      bool? hasReachedMax}) {
    return LoanContractState(
        status: status ?? this.status,
        loanList: loanList ?? this.loanList,
        currentPage: currentPage ?? this.currentPage,
        failure: failure ?? this.failure,
        hasReachedMax: hasReachedMax ?? this.hasReachedMax);
  }

  @override
  List<Object?> get props =>
      [status, loanList, currentPage, failure, hasReachedMax];
}
