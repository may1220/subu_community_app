import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';
import 'package:vshop/features/auth/domain/usecases/auth_usecase.dart';

part 'change_pin_state.dart';

@injectable
class ChangePinCubit extends Cubit<ChangePinState> {
  AuthUseCase authUseCase;

  ChangePinCubit(this.authUseCase) : super(ChangePinInitial());
  Future<void> changePIN(String oldPin, String newPin) async {
    emit(ChangePinLoading());
    final result = await authUseCase.changePin(oldPin, newPin);
    result.fold((l) => emit(ChangePinError(l)),
        (r) => emit(ChangePinSuccess(authResponse: r)));
  }
}
