import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';
import 'package:vshop/flavors.dart';

class RefreshTokenService {
  static Future<String?> setRefreshToken() async {
    var dio = Dio();
    dio.interceptors.addAll([
      if (kDebugMode)
        PrettyDioLogger(
            requestHeader: true,
            requestBody: true,
            responseBody: true,
            responseHeader: false,
            error: true,
            compact: true,
            maxWidth: 90)
    ]);
    var box = Hive.box<AuthResponse>("login_user");

    Map<String, String?> requestBody = {
      "access_token": box.get('auth_user')?.accessToken,
      "refresh_token": box.get('auth_user')?.refreshToken
    };
    debugPrint('$requestBody');

    var response = await dio.request('${F.apiUrl}/v1/auth/refresh',
        data: requestBody, options: Options(method: 'POST'));
    debugPrint("${response.data}");
    if (response.statusCode == 200) {
      debugPrint("REFRESH TOKEN SUCCESS ::");
      String? accessToken = response.data['payload']['data']?['access_token'];
      String? refreshToken = response.data['payload']['data']?['refresh_token'];

      var authUser = box.get("auth_user");
      debugPrint('OLD USER :: $authUser');

      var newUser = authUser?.copyWith(
          accessToken: accessToken,
          refreshToken: refreshToken,
          lastTokenTime: DateTime.now().millisecondsSinceEpoch);

      debugPrint('NEW USER :: $newUser');
      await box.put('auth_user', newUser!);
      return accessToken;
    }
    return null;
  }
}
