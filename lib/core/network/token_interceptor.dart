import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vshop/core/error/dio_error_response.dart';
import 'package:vshop/core/network/refresh_token_service.dart';
import 'package:vshop/features/auth/domain/entities/auth_response.dart';
import 'package:vshop/flavors.dart';

@lazySingleton
class AppendTokenInterceptor extends Interceptor {
  Box<AuthResponse> box = Hive.box<AuthResponse>("login_user");

  int? _lastTokenTime;
  String? _lastToken;

  void _setLastToken(String token, int lastTokenTime) {
    _lastToken = token;
    _lastTokenTime = lastTokenTime;
  }

  static const _exceptions = [
    '/v1/related-cs-phone',
    '/v1/committees/login',
    '/data/2.5/weather',
    '/v1/app-versions/committee'
  ];
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    debugPrint('ON RESPONSE');
    super.onResponse(response, handler);
  }

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    debugPrint('ON ERROR');

    if (err.response?.statusCode == 401 &&
        (err.response?.data['errors']['data']?['is_token_expired'] ?? false)) {
      debugPrint('ON ERROR FOR TOKEN EXPIRED');

      try {
        String? token = await RefreshTokenService.setRefreshToken();
        //_lastToken = box.get('auth_user')?.accessToken;
        _lastToken = token;
        Response<dynamic> response = await retry(err);
        return handler.resolve(response);
      } on DioException catch (e) {
        return handler.reject(e);
      }
    }
    super.onError(err, handler);
  }

  Future<Response<dynamic>> retry(DioException err) async {
    var dio = Dio();

    var requestOptions = err.requestOptions;
    var locale = requestOptions.headers['locale'];
    Map<String, String?> header = {
      "Authorization": 'Bearer $_lastToken',
      "locale": locale ?? 'my'
    };
    var response = await dio.request(F.apiUrl + requestOptions.path,
        data: requestOptions.data,
        queryParameters: requestOptions.queryParameters,
        cancelToken: requestOptions.cancelToken,
        options: Options(method: requestOptions.method, headers: header),
        onSendProgress: requestOptions.onSendProgress,
        onReceiveProgress: requestOptions.onReceiveProgress);
    return response;
  }

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    var instance = await SharedPreferences.getInstance();
    var locale = instance.getString('locale') ?? 'my';
    options.headers['locale'] = locale;
    if (!_exceptions.any(options.path.startsWith)) {
      int currentTime = DateTime.now().millisecondsSinceEpoch;

      _lastTokenTime = box.get('auth_user')?.lastTokenTime ?? currentTime;
      _lastToken = box.get('auth_user')?.accessToken;
      String? refreshToken = box.get('auth_user')?.refreshToken;
      bool isTimeDiff = currentTime - _lastTokenTime! >= (1000 * 60 * 20);
      // bool isTimeDiff = currentTime - _lastTokenTime! >= (1000 * 60 * 1);
      debugPrint('TOKEN TIME IS DIFF :: $isTimeDiff');
      if (_lastToken == null || refreshToken == null) {
        return handler.reject(DioException.badResponse(
            statusCode: 401,
            requestOptions: RequestOptions(),
            response: Response(
              statusCode: 401,
              requestOptions: RequestOptions(),
            )));
      }

      if (isTimeDiff) {
        debugPrint('TOKEN EXPIRED! :: REQUEST NEW TOKEN');
        debugPrint(
            "HAS REFRESH TOKEN :: ${box.get('auth_user')?.refreshToken != null}");
        // Token refresh every 20 minutes
        try {
          await RefreshTokenService.setRefreshToken();
          _lastToken = box.get('auth_user')?.accessToken;
        } on DioException catch (e) {
          debugPrint("${e.response?.data}");
          return handler.reject(e);
        }
      }

      if (_lastToken != null) {
        debugPrint(_lastToken);
        options.headers['Authorization'] = 'Bearer $_lastToken';
      }
    } else {
      debugPrint('with exception route');
    }

    return super.onRequest(options, handler);
  }
}
