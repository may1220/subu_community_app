import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';
import 'package:vshop/features/auth/domain/usecases/auth_usecase.dart';
import 'package:vshop/features/home/presentation/cubit/home_cubit.dart';
import 'package:vshop/injection/injection_container.dart';

part 'auth_state.dart';

@lazySingleton
class Ticker {
  const Ticker();
  Stream<int> tick({required int ticks}) {
    return Stream.periodic(const Duration(seconds: 1), (x) => ticks - x - 1)
        .take(ticks);
  }
}

@injectable
class AuthCubit extends Cubit<AuthState> {
  AuthUseCase authUseCase;
  final Ticker _ticker;

  AuthCubit(this.authUseCase, this._ticker) : super(AuthInitial());
  Future<void> login(String username, String pinCode) async {
    emit(AuthLoading());
    getIt<HomeCubit>().setInit();
    final result = await authUseCase.login(username, pinCode);
    result.fold((l) {
      if (l is LoginAttemptExceedFailure) {
        started();
      } else {
        emit(AuthError(l));
      }
    }, (r) => emit(AuthSuccess(authResponse: r)));
  }

  StreamSubscription<int>? _tickerSubscription;
  @override
  Future<void> close() {
    _tickerSubscription?.cancel();
    return super.close();
  }

  void started() {
    /// In case of there is an subscription exists, we have to cancel it
    _tickerSubscription?.cancel();

    /// triggers the TimerRunInProgress state
    emit(AuthErrorWithAttemptExceeds(60));

    /// makes the subscription listen to TimerTicked state
    _tickerSubscription = _ticker.tick(ticks: 60).listen((duration) {
      debugPrint('$duration');
      onTicked(duration);
    });
  }

  void onTicked(int duration) {
    debugPrint('on ticked $duration');

    if (duration > 0) {
      emit(AuthErrorWithAttemptExceeds(duration));
    } else {
      emit(AuthError(const UnknownFailure('', '')));
    }

    /// triggers TimerRunComplete state
  }

  Future<void> logout() async {
    emit(AuthLoading());
    final result = await authUseCase.logout();
    result.fold((l) => emit(AuthError(l)), (r) {
      //  getIt<HomeCubit>().setInit();
      emit(AuthSuccess());
    });
  }
}
