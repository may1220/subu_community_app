import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/deposit_contract/data/models/models.dart';
import 'package:vshop/features/deposit_contract/data/models/request_model/contract_request_model.dart';
import 'package:vshop/features/deposit_contract/domain/entities/deposit_contract_response.dart';
import 'package:vshop/features/deposit_contract/domain/usecases/usecase.dart';

part 'deposit_contract_state.dart';

@injectable
class DepositContractCubit extends Cubit<DepositContractState> {
  final GetDepositContractList getDepositContractList;
  DepositContractCubit(this.getDepositContractList)
      : super(const DepositContractState(status: DepositStatus.initial));

  int _pageSize = 10;
  Future<void> getDepositList() async {
    emit(const DepositContractState(status: DepositStatus.loading));
    var param = ContractRequestModel(pageNo: 1, pageSize: _pageSize);
    var result = await getDepositContractList.call(param);
    result.fold(
        (l) => emit(
            DepositContractState(status: DepositStatus.failure, failure: l)),
        (r) => emit(DepositContractState(
            status: DepositStatus.success,
            hasReachedMax: r.payload.metadata!.totalPages ==
                r.payload.metadata!.currentPage,
            currentPage: r.payload.metadata == null
                ? null
                : r.payload.metadata!.currentPage!,
            depositList: r.payload.data)));
  }

  Future<void> loadMore() async {
    if (state.hasReachedMax ?? false) return;

    var param = ContractRequestModel(
        pageNo: (state.currentPage ?? 1) + 1, pageSize: _pageSize);
    var result = await getDepositContractList.call(param);
    result.fold(
        (l) => emit(
            DepositContractState(status: DepositStatus.failure, failure: l)),
        (r) => emit(state.copyWith(
            status: DepositStatus.success,
            hasReachedMax: r.payload.metadata!.totalPages ==
                r.payload.metadata!.currentPage,
            currentPage: r.payload.data.isNotEmpty
                ? (r.payload.metadata == null
                    ? null
                    : r.payload.metadata!.currentPage!)
                : state.currentPage,
            depositList: state.depositList == null
                ? r.payload.data
                : List.of(state.depositList!)
              ..addAll(r.payload.data))));
  }
}
