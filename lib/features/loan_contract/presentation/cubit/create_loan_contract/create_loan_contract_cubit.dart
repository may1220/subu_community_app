import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/loan_contract/data/models/request/create/create_contract_request_model.dart';
import 'package:vshop/features/loan_contract/domain/entities/create_loan_contract_response.dart';
import 'package:vshop/features/loan_contract/domain/usecases/loan_contract_usecase.dart';

part 'create_loan_contract_state.dart';
part 'create_loan_contract_cubit.freezed.dart';

@injectable
class CreateLoanContractCubit extends Cubit<CreateLoanContractState> {
  final CreateLoanContract createContract;
  CreateLoanContractCubit(this.createContract)
      : super(const CreateLoanContractState.initial());
  Future<void> createLoanContract(
      CreateContractRequestModel requestModel) async {
    emit(const CreateLoanContractState.loading());
    var result = await createContract.call(requestModel);
    result.fold((l) => emit(CreateLoanContractState.error(failure: l)),
        (r) => emit(CreateLoanContractState.success(response: r)));
  }
}
