import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';
import 'package:vshop/features/auth/domain/repositories/user_token_repository.dart';
import '../../../../core/error/exception.dart';
import '../../../../core/utils/helper/network_connection.dart';
import '../../../../injection/injection_container.dart';
import '../datasources/user_token_datasource.dart';

@LazySingleton(as: UserTokenRepository)
class UserTokenRepositoryImpl implements UserTokenRepository {
  var box = Hive.box<AuthResponse>("login_user");
  final UserTokenDatasource datasource;

  UserTokenRepositoryImpl(this.datasource);

  @override
  Future<Either<Exception, bool>> isUserAuthenticated() async {
    var user = box.get('auth_user');

    if (user == null ||
        user.isFirstLogin == null ||
        (user.isFirstLogin ?? false)) {
      return Left(Exception(['User Not Authenticated']));
    } else {
      return Right(user.isFirstLogin!);
    }
  }

  @override
  Future<Either<Exception, bool>> removeToken() async {
    try {
      var result = await box.clear();
      if (result > 0) {
        return const Right(true);
      }
      return Left(Exception('SharedPref Instant not occur'));
    } on Exception {
      return Left(Exception('Token Can\'t Remove'));
    }
  }

  @override
  Future<Either<Exception, bool>> saveAuthResponse(
      AuthResponse authResponse) async {
    try {
      await box.put('auth_user', authResponse);
      return const Right(true);
    } on Exception catch (e) {
      return Left(Exception(e));
    }
  }

  @override
  Future<Either<Failure, bool>> updateDeviceToken() async {
    try {
      var connected = await getIt<NetworkConnection>().isConnected;
      if (connected) {
        FirebaseMessaging messaging = FirebaseMessaging.instance;
        String? token = await messaging.getToken();
        debugPrint('#### UserCubit =>');
        String userId = box.get('auth_user')?.userId ?? '';
        var isUpdate = await datasource.updateToken(
            {"id": userId, "device_id": token ?? '', "appName": "farmer"});

        return Right(true);
      } else {
        return const Left(
            ConnectionFailure('Check network connections', 'no internet!'));
      }
    } on DioException catch (e) {
      return Left(DioExceptions.fromDioError(e).failure);
    }
  }
}
