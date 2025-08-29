part of 'deposit_contract_cubit.dart';

enum DepositStatus { initial, loading, success, failure }

class DepositContractState extends Equatable {
  final DepositStatus status;
  final List<DepositContract>? depositList;
  final int? currentPage;
  final Failure? failure;
  final bool? hasReachedMax;

  const DepositContractState(
      {required this.status,
      this.depositList,
      this.currentPage,
      this.failure,
      this.hasReachedMax});

  DepositContractState copyWith(
      {DepositStatus? status,
      List<DepositContract>? depositList,
      int? currentPage,
      Failure? failure,
      bool? hasReachedMax}) {
    return DepositContractState(
        status: status ?? this.status,
        depositList: depositList ?? this.depositList,
        currentPage: currentPage ?? this.currentPage,
        failure: failure ?? this.failure,
        hasReachedMax: hasReachedMax ?? this.hasReachedMax);
  }

  @override
  List<Object?> get props =>
      [status, depositList, currentPage, failure, hasReachedMax];
}
