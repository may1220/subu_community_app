import 'package:injectable/injectable.dart';

import '../../../../core/network/api_service.dart';

abstract class UserTokenDatasource {
  Future<dynamic> updateToken(Map<String, String> token);
}

@LazySingleton(as: UserTokenDatasource)
class UserTokenDatasourceImpl extends UserTokenDatasource {
  final ApiService apiService;

  UserTokenDatasourceImpl(this.apiService);

  @override
  Future<dynamic> updateToken(Map<String, String> tokenData) {
    return apiService.updateDeviceToken(updateToken: tokenData);
  }
}
