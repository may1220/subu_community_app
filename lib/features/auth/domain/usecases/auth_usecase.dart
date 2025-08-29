import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';
import 'package:vshop/features/auth/domain/repositories/auth_repository.dart';

import '../entities/forgot_pin_response.dart';

@LazySingleton()
class AuthUseCase {
  final AuthRepository authRepository;
  AuthUseCase(this.authRepository);
  Future<Either<Failure, AuthResponse>> login(String username, String pinCode) {
    return authRepository.login(username, pinCode);
  }

  Future<Either<Failure, AuthResponse>> changePin(
      String oldPin, String newPin) {
    return authRepository.changePin(oldPin, newPin);
  }

  Future<Either<Failure, AuthResponse>> logout() {
    return authRepository.logout();
  }

  Future<Either<Failure, ForgotPinResponse>> forgotPin(String phoneNo) {
    return authRepository.forgotPin(phoneNo);
  }
}
