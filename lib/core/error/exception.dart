import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:vshop/core/error/dio_error_response.dart';
import 'package:vshop/core/error/failure.dart';
import 'package:vshop/features/auth/presentation/cubit/user_token_cubit.dart';
import 'package:vshop/injection/injection_container.dart';

class DioExceptions implements Exception {
  late String message;
  late Failure failure;

  DioExceptions.fromDioError(DioException dioError) {
    switch (dioError.type) {
      ///Error exception for response
      case DioExceptionType.badResponse:
        if (dioError.response?.data == null) {
          message = 'Oops something went wrong';
          failure = ServerFailure('${dioError.response?.statusCode}', message);
          break;
        } else {
          DioErrorResponse? response =
              DioErrorResponse.fromJson(dioError.response?.data);
          message = _handleError(
            dioError.response?.statusCode,
            response,
          );
          if (dioError.response?.statusCode == 401) {
            if (response.error?.data == null) {
              failure =
                  ServerFailure('${dioError.response!.statusCode!}', message);
              getIt<UserTokenCubit>().removeToken();
              break;
            }

            if ((response.error?.data?.isTokenExpired ?? false)) {
              failure =
                  ServerFailure('${dioError.response!.statusCode!}', message);
              break;
            }
            if ((response.error?.data?.isAttemptExceeded ?? false)) {
              failure = LoginAttemptExceedFailure(
                  '${dioError.response!.statusCode!}', message);
              break;
            }
            if (response.error?.data?.isDeactivated ?? false) {
              failure = UserDeactivateFailure(
                  '${dioError.response!.statusCode!}', message);
              getIt<UserTokenCubit>().removeToken();
              break;
            }
          }
          failure = ServerFailure('${dioError.response!.statusCode!}', message);
          break;
        }

      ///Error exception for cancel state , especially occur request cance, network connection failure
      case DioExceptionType.cancel:
        message = "Request to API server was cancelled";
        failure = ConnectionFailure('Request Cancelled', message);
        break;

      ///Error exception for connectionTimeout state , especially occur when network connection is failure
      case DioExceptionType.connectionTimeout:
        message = "Connection timeout with API server";
        failure = ConnectionFailure('Check network connections', message);
        break;

      ///Error exception for receiveTimeout state , especially occur when network connection is failure
      case DioExceptionType.receiveTimeout:
        message = "Receive timeout in connection with API server";
        failure = ConnectionFailure('Check network connections', message);
        break;

      ///Error exception for sendTimeout state , especially occur when network connection is failure
      case DioExceptionType.sendTimeout:
        message = "Send timeout in connection with API server";
        failure = ConnectionFailure('Check network connections', message);
        break;
      case DioExceptionType.unknown:
        message = "Unknown! Internal Server Occur";
        failure = UnknownFailure('Unknown Error', message);
        break;
      default:
        message = 'Oops something went wrong';
        failure = UnknownFailure("Error", message);
        break;
    }
  }

  ///Prepare for response message with related status code
  String _handleError(int? statusCode, DioErrorResponse? error) {
    debugPrint('status $statusCode');
    switch (statusCode) {
      case 400:
        return error?.error?.message ?? 'Bad request';
      case 401:
        return error?.error?.message ?? 'Unauthorized';
      case 403:
        return error?.error?.message ?? 'Forbidden';
      case 404:
        return error?.error?.message ?? 'Not Found';
      case 500:
        return 'Internal server error';
      case 502:
        return 'Bad gateway';
      default:
        return 'Oops something went wrong';
    }
  }

  @override
  String toString() => message;

  Failure toFailure() => failure;
}
