import 'package:dartz/dartz.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';

import '../entities/forgot_pin_response.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthResponse>> login(String username, String userCode);
  Future<Either<Failure, AuthResponse>> changePin(String oldPin, String newPin);
  Future<Either<Failure, ForgotPinResponse>> forgotPin(String phoneNo);

  Future<Either<Failure, AuthResponse>> logout();
}
