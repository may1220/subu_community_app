import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/loan_contract/data/models/request/transfer_request_model.dart';
import 'package:vshop/features/loan_contract/domain/entities/transfer_credit_point_response.dart';
import 'package:vshop/features/loan_contract/domain/usecases/loan_contract_usecase.dart';

part 'transfer_credit_state.dart';
part 'transfer_credit_cubit.freezed.dart';

@injectable
class TransferCreditCubit extends Cubit<TransferCreditState> {
  final TransferToOneMember transferToOne;
  final TransferToAllMember transferToAll;
  TransferCreditCubit(this.transferToOne, this.transferToAll)
      : super(const TransferCreditState.initial());
  Future<void> transferToOneMember(TransferCreditRequestModel param) async {
    emit(const TransferCreditState.loading());
    var result = await transferToOne.call(param);
    result.fold((l) => emit(TransferCreditState.error(failure: l)),
        (r) => emit(TransferCreditState.success(response: r)));
  }

  Future<void> transferToAllMember(TransferCreditRequestModel param) async {
    emit(const TransferCreditState.loading());
    var result = await transferToAll.call(param);
    result.fold((l) => emit(TransferCreditState.error(failure: l)),
        (r) => emit(TransferCreditState.success(response: r)));
  }
}
