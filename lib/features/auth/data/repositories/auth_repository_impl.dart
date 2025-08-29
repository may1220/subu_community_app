import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/exception.dart';
import 'package:vshop/core/utils/helper/cryptom.dart';
import 'package:vshop/features/auth/data/models/auth_response/auth_response_model.dart';
import 'package:vshop/features/auth/data/models/request_param/login_request_param.dart';
import 'package:vshop/injection/injection_container.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/features/auth/data/datasources/auth_user_datasource.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:vshop/features/auth/domain/repositories/auth_repository.dart';
import 'package:vshop/features/auth/presentation/cubit/user_token_cubit.dart';

import '../../domain/entities/forgot_pin_response.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthUserDatasource authUserDatasource;

  AuthRepositoryImpl(this.authUserDatasource);
  var box = Hive.box<AuthResponse>("login_user");

  @override
  Future<Either<Failure, AuthResponse>> login(
      String username, String pinCode) async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        //prepare to request
        String? _deviceToken = await FirebaseMessaging.instance
            .getToken()
            .onError((error, stackTrace) {
          return null;
        });
        String encryptedPIN = await Cryptom.text(pinCode);
        LoginRequestParam loginRequest = LoginRequestParam(
            username: username, pinCode: encryptedPIN, deviceId: _deviceToken);
        AuthResponseModel result = await authUserDatasource.login(loginRequest);
        AuthResponse authResponse = AuthResponse.fromModel(result);

        await getIt<UserTokenCubit>().saveAuthUserResponse(authResponse);

        return Right(authResponse);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }

  @override
  Future<Either<Failure, AuthResponse>> logout() async {
    try {
      var authUser = box.get("auth_user");
      LogoutRequestParam logoutParam = LogoutRequestParam(
          accessToken: authUser?.accessToken,
          refreshToken: authUser?.refreshToken);
      var result = await authUserDatasource.logout(logoutParam);
      if (result.statusCode == 200) {
        await getIt<UserTokenCubit>().removeToken();
      }
      AuthResponse authResponse = AuthResponse.fromModel(result);
      return Right(authResponse);
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }

  @override
  Future<Either<Failure, AuthResponse>> changePin(
      String oldPin, String newPin) async {
    try {
      String encryptedOldPIN = await Cryptom.text(oldPin);
      String encryptedNewPIN = await Cryptom.text(newPin);
      var result =
          await authUserDatasource.changePin(encryptedOldPIN, encryptedNewPIN);
      await getIt<UserTokenCubit>().removeToken();
      AuthResponse authResponse = AuthResponse.fromModel(result);
      var authUser = box.get("auth_user");
      authUser = authUser?.copyWith(isFirstLogin: false);
      await box.put('auth_user', authUser ?? AuthResponse());

      // StorageUtils.setBool('isFirstTime', false);
      return Right(authResponse);
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }

  @override
  Future<Either<Failure, ForgotPinResponse>> forgotPin(String phoneNo) async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        //prepare to request
        var response = await authUserDatasource.forgotPin(phoneNo);
        var forgotPinResponse = ForgotPinResponse.fromModel(response);
        return Right(forgotPinResponse);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }
}
