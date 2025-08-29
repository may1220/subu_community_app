import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/error/failure.dart';
import '../../../domain/entities/forgot_pin_response.dart';
import '../../../domain/usecases/auth_usecase.dart';

part 'forgot_pin_state.dart';
part 'forgot_pin_cubit.freezed.dart';

@injectable
class ForgotPinCubit extends Cubit<ForgotPinState> {
  final AuthUseCase authUseCase;
  ForgotPinCubit(this.authUseCase) : super(const ForgotPinState.initial());
  Future<void> forgotPin(String phoneNo) async {
    emit(const ForgotPinState.loading());
    var result = await authUseCase.forgotPin(phoneNo);
    result.fold((l) => emit(ForgotPinState.error(failure: l)),
        (r) => emit(ForgotPinState.loaded(response: r)));
  }
}
