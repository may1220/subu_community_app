import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/loan_contract/data/models/request/collect_cash_request_model.dart';
import 'package:vshop/features/loan_contract/domain/entities/collect_cash_response.dart';
import 'package:vshop/features/loan_contract/domain/usecases/loan_contract_usecase.dart';

part 'collect_cash_state.dart';
part 'collect_cash_cubit.freezed.dart';

@injectable
class CollectCashCubit extends Cubit<CollectCashState> {
  final CollectCashFromMember collectCashFromMemberUsecase;
  CollectCashCubit(this.collectCashFromMemberUsecase)
      : super(CollectCashState.initial());
  Future<void> collectCash(
      CollectCashParam param, CollectCashRequestModel request) async {
    emit(CollectCashState.loading());
    var result = await collectCashFromMemberUsecase.call(param, request);
    result.fold((l) => emit(CollectCashState.error(failure: l)),
        (r) => emit(CollectCashState.success(response: r)));
  }
}
