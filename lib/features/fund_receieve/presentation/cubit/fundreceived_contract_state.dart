part of 'fundreceived_contract_cubit.dart';

enum FundReceivedStatus { initial, loading, success, failure }

class FundReceivedContractState extends Equatable {
  final FundReceivedStatus status;
  final List<FundReceivedContract>? fundReceivedList;
  final int? currentPage;
  final Failure? failure;
  final bool? hasReachedMax;

  const FundReceivedContractState(
      {required this.status,
      this.fundReceivedList,
      this.currentPage,
      this.failure,
      this.hasReachedMax});

  FundReceivedContractState copyWith(
      {FundReceivedStatus? status,
      List<FundReceivedContract>? fundReceivedList,
      int? currentPage,
      Failure? failure,
      bool? hasReachedMax}) {
    return FundReceivedContractState(
        status: status ?? this.status,
        fundReceivedList: fundReceivedList ?? this.fundReceivedList,
        currentPage: currentPage ?? this.currentPage,
        failure: failure ?? this.failure,
        hasReachedMax: hasReachedMax ?? this.hasReachedMax);
  }

  @override
  List<Object?> get props =>
      [status, fundReceivedList, currentPage, failure, hasReachedMax];
}
