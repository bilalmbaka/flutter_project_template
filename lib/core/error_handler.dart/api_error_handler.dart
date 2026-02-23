import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:wastemonie_mobile_app_v2/core/error_handler.dart/exception_types.dart';

class ApiErrorHandler {
  static ApiException handleException({
    required Object exception,
    StackTrace? stacktrace,
  }) {
    if (exception is DioException) {
      final response = exception.response;

      if (exception.type == DioExceptionType.cancel) {
        return RequestCancelledException(exception: exception, statusCode: 400);
      }

      if (exception.type == DioExceptionType.connectionTimeout ||
          exception.type == DioExceptionType.connectionError ||
          exception.type == DioExceptionType.receiveTimeout ||
          exception.type == DioExceptionType.sendTimeout) {
        return NoInternetException(exception: exception, statusCode: 400);
      }

      if (response?.data is Map) {
        return ApiException(
          exception: exception,
          statusCode: response?.statusCode ?? 400,
        );
      }

      return ApiException(
        exception: exception,
        statusCode: response?.statusCode ?? 500,
      );
    } else if (exception is TimeoutException || exception is SocketException) {
      return NoInternetException(exception: exception, statusCode: 400);
    } else {
      return ApiException(exception: exception, statusCode: 500);
    }
  }
}
