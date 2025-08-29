import 'package:dartz/dartz.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';

import '../../../../core/error/failure.dart';

abstract class UserTokenRepository {
  Future<Either<Exception, bool>> removeToken();
  Future<Either<Exception, bool>> saveAuthResponse(AuthResponse authResponse);

  Future<Either<Exception, bool>> isUserAuthenticated();
  Future<Either<Failure, bool>> updateDeviceToken();
}
