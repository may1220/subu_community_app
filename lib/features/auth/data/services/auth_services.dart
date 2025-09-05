import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/http.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:vshop/features/auth/data/models/auth_response/auth_response_model.dart';
import 'package:vshop/features/auth/data/models/request_param/login_request_param.dart';
import 'package:vshop/core/network/token_interceptor.dart';
import 'package:vshop/flavors.dart';
import 'package:vshop/injection/injection_container.dart';

import '../models/forgot_pin_model.dart';

part 'auth_services.g.dart';

@injectable
@RestApi(baseUrl: "no need api")
abstract class AuthApiService {
  factory AuthApiService(Dio dio, {String? baseUrl}) = _AuthApiService;
  @factoryMethod
  static AuthApiService create({@factoryParam String? baseUrl}) {
    String url = baseUrl ?? F.apiUrl;
    // Map loopback to Android emulator host when needed
    try {
      final uri = Uri.parse(url);
      final isLoopback = uri.host == 'localhost' || uri.host == '127.0.0.1';
      if (!kIsWeb && Platform.isAndroid && isLoopback) {
        url = uri.replace(host: '192.168.88.66').toString();
      }
    } catch (_) {
      // Keep original url if parsing fails
    }

    final dio = Dio();
    dio.options = BaseOptions(
        receiveTimeout: const Duration(milliseconds: 15000),
        connectTimeout: const Duration(milliseconds: 15000));
    dio.interceptors.addAll([
      getIt<AppendTokenInterceptor>(),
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
    print('API URL: Auth Service ################### $url');
    return AuthApiService(dio, baseUrl: url);
  }

  @Header("Content-Type:application/json")
  @POST("/v1/committees/login")
  Future<AuthResponseModel> login(
    @Body() LoginRequestParam body,
  );

  @POST("/v1/committees/logout")
  Future<AuthResponseModel> logout(@Body() LogoutRequestParam logoutParam);

  @PATCH("/v1/committees/change-pin")
  Future<AuthResponseModel> changePin(
    @Body() Map<String, dynamic> body,
  );
  @GET("/v1/related-cs-phone")
  Future<ForgotPinModel> forgotPin(@Query('phone_no') String phoneNo);
}
