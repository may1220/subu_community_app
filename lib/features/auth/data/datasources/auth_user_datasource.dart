import 'package:injectable/injectable.dart';
import 'package:vshop/features/auth/data/models/auth_response/auth_response_model.dart';
import 'package:vshop/features/auth/data/models/request_param/login_request_param.dart';
import 'package:vshop/features/auth/data/services/auth_services.dart';

import '../models/forgot_pin_model.dart';

abstract class AuthUserDatasource {
  Future<AuthResponseModel> login(LoginRequestParam param);
  Future<AuthResponseModel> changePin(String oldPin, String newPin);
  Future<ForgotPinModel> forgotPin(String phoneNo);

  Future<AuthResponseModel> logout(LogoutRequestParam logoutParam);
}

@LazySingleton(as: AuthUserDatasource)
class AuthUserDatasourceImpl implements AuthUserDatasource {
  final AuthApiService apiService;

  AuthUserDatasourceImpl(this.apiService);
  @override
  Future<AuthResponseModel> login(LoginRequestParam loginParam) {
    return apiService.login(loginParam);
  }

  @override
  Future<AuthResponseModel> logout(LogoutRequestParam logoutParam) {
    return apiService.logout(logoutParam);
  }

  @override
  Future<AuthResponseModel> changePin(String oldPin, String newPin) {
    var response = {'old_pin': oldPin, 'new_pin': newPin};
    return apiService.changePin(response);
  }

  @override
  Future<ForgotPinModel> forgotPin(String phoneNo) {
    return apiService.forgotPin(phoneNo);
  }
}
