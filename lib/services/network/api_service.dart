import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:wastemonie_mobile_app_v2/core/error_handler.dart/api_error_handler.dart';
import 'package:wastemonie_mobile_app_v2/core/helpers/app_configuation.dart';
import 'package:wastemonie_mobile_app_v2/domain/entities/progress.dart';
import 'package:wastemonie_mobile_app_v2/domain/entities/response.dart';
import 'package:wastemonie_mobile_app_v2/services/network/interceptors/auth_interceptor.dart';
import '../base_state.dart';

final StreamController<Progress> sendProgressController =
    StreamController<Progress>();

class ApiService {
  final String? accessToken;
  final Dio _dio;
  final bool unAuthorized;
  final String _baseUrl = appConfiguration.value.baseUrl;

  ApiService({this.accessToken, this.unAuthorized = false})
    : _dio = Dio(
        BaseOptions(
          sendTimeout: const Duration(seconds: 30),
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
          receiveDataWhenStatusError: true,
        ),
      ) {
    if (unAuthorized == false) {
      _dio.interceptors.add(AuthInterceptor(accesstoken: accessToken));
    }

    _dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: true,
        error: true,
        compact: true,
        enabled: kDebugMode,
      ),
    );
  }

  Future<BaseState<ResponseDTO>> get(
    String endpoint, {
    String? baseUrl,
    CancelToken? cancelToken,
    Map<String, dynamic>? queryParam,
    Map<String, dynamic>? body,
  }) async {
    try {
      final response = await _dio.get(
        '${baseUrl ?? _baseUrl}$endpoint',
        queryParameters: queryParam,
        data: body,
        cancelToken: cancelToken,
      );
      return _handleResponse(response);
    } catch (e) {
      throw ApiErrorHandler.handleException(exception: e);
    }
  }

  Future<BaseState<ResponseDTO>> patch(
    String endpoint, {
    String? baseUrl,
    Map<String, dynamic>? body,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.patch(
        '${baseUrl ?? _baseUrl}$endpoint',
        data: body,
        cancelToken: cancelToken,
      );
      return _handleResponse(response);
    } catch (e) {
      throw ApiErrorHandler.handleException(exception: e);
    }
  }

  Future<BaseState<ResponseDTO>> post(
    String endpoint, {
    String? baseUrl,
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
    FormData? formData,
    CancelToken? cancelToken,
  }) async {
    try {
      // Build options with custom headers
      Options? options;
      if (headers != null) {
        // If custom headers provided, use them
        options = Options(headers: headers);
      } else if (formData == null) {
        // If no custom headers and no formData, set default JSON content type
        options = Options(
          headers: {HttpHeaders.contentTypeHeader: "application/json"},
        );
      }

      final response = await _dio.post(
        '${baseUrl ?? _baseUrl}$endpoint',
        data: formData ?? body,
        cancelToken: cancelToken,
        options: options,
        onSendProgress: (int sent, int total) {
          sendProgressController.add(
            Progress(progress: sent, listenerId: endpoint),
          );
        },
      );
      return _handleResponse(response);
    } catch (e) {
      throw ApiErrorHandler.handleException(exception: e);
    }
  }

  Future<BaseState<ResponseDTO>> delete(
    String endpoint, {
    String? baseUrl,
    Map<String, dynamic>? body,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.delete(
        '${baseUrl ?? _baseUrl}$endpoint',
        data: body,
        cancelToken: cancelToken,
      );
      return _handleResponse(response);
    } catch (e) {
      throw ApiErrorHandler.handleException(exception: e);
    }
  }

  Future<BaseState<ResponseDTO>> put(
    String endpoint, {
    String? baseUrl,
    Map<String, dynamic>? body,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.put(
        '${baseUrl ?? _baseUrl}$endpoint',
        data: body,
        cancelToken: cancelToken,
      );
      return _handleResponse(response);
    } catch (e) {
      throw ApiErrorHandler.handleException(exception: e);
    }
  }

  BaseState<ResponseDTO> _handleResponse(Response response) {
    final body = response.data;

    if (body is! Map<String, dynamic>) {
      return BaseState.success(
        ResponseDTO(
          success: true,
          statusCode: response.statusCode,
          message: "successful",
          data: body,
        ),
      );
    }

    final data = ResponseDTO.fromJson({
      ...body,
      'statusCode': (body['statusCode'] != null)
          ? body['statusCode']
          : response.statusCode,
    });

    if (data.success) {
      return BaseState<ResponseDTO>.success(data);
    } else {
      throw ApiErrorHandler.handleException(
        exception: DioException(requestOptions: response.requestOptions),
      );
    }
  }
}
