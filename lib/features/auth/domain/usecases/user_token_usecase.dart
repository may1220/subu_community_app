import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';
import 'package:vshop/features/auth/domain/repositories/user_token_repository.dart';

import '../../../../core/error/failure.dart';

@LazySingleton()
class UserTokenUsecase {
  final UserTokenRepository repository;
  UserTokenUsecase(this.repository);
  Future<Either<Exception, bool>> isUserAuthenticated() async {
    return await repository.isUserAuthenticated();
  }

  Future<Either<Exception, bool>> saveAuthResponse(
      AuthResponse authResponse) async {
    return await repository.saveAuthResponse(authResponse);
  }

  Future<Either<Exception, bool>> removeToken() async {
    return await repository.removeToken();
  }

  Future<Either<Failure, bool>> updateDeviceToken() async {
    return await repository.updateDeviceToken();
  }
}
