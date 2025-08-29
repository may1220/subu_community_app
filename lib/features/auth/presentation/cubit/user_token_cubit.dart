import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';
import 'package:vshop/features/auth/domain/usecases/user_token_usecase.dart';

part 'user_token_state.dart';

@lazySingleton
class UserTokenCubit extends Cubit<UserTokenState> {
  final UserTokenUsecase userTokenUsecase;
  UserTokenCubit(this.userTokenUsecase) : super(const UserTokenState._());

  Future<void> isUserAuthenticate() async {
    var result = await userTokenUsecase.isUserAuthenticated();

    result.fold((l) {
      emit(const UserTokenState.unauthenticate());
    }, (r) async {
      var d = await userTokenUsecase.updateDeviceToken();
      d.fold((l) => debugPrint("#### UserCubit refresh failure$l"),
          (r) => debugPrint("#### UserCubit refresh Success$r"));
      emit(const UserTokenState.authenticate());
    });
  }

  Future<void> saveAuthUserResponse(AuthResponse authResponse) async {
    var result = await userTokenUsecase.saveAuthResponse(authResponse);
    result.fold((l) {
      emit(UserTokenState.error(l));
    }, (r) {
      emit(const UserTokenState.authenticate());
    });
  }

  Future<void> removeToken() async {
    var result = await userTokenUsecase.removeToken();
    result.fold((l) {
      emit(UserTokenState.error(l));
    }, (r) {
      emit(const UserTokenState.unauthenticate());
    });
  }
}
