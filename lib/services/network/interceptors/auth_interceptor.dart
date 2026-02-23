import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:wastemonie_mobile_app_v2/core/constants/app_constants.dart';
import 'package:wastemonie_mobile_app_v2/core/helpers/app_configuation.dart';
import 'package:wastemonie_mobile_app_v2/core/helpers/helpers.dart';
import 'package:wastemonie_mobile_app_v2/core/routes/app_routes.dart';
import 'package:wastemonie_mobile_app_v2/services/shared_pres_service.dart';

class AuthInterceptor extends Interceptor {
  const AuthInterceptor({this.accesstoken});

  final String? accesstoken;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (accesstoken != null && accesstoken?.trim() != "") {
      options.headers["Authorization"] = "Bearer $accesstoken";
    } else {
      final sharedPrefs = SharedPrefsService();

      final accessToken = await sharedPrefs.getString(
        AppConstants.accessTokenKey,
      );

      if (accessToken == null || accessToken.trim().isEmpty) {
        return handler.reject(
          DioException(
            requestOptions: options,
            response: Response(
              statusCode: 401,
              requestOptions: options,
              data: {"message": 'Access token is missing'},
            ),
          ),
          true,
        );
      }

      final expired = JwtDecoder.isExpired(accessToken);

      if (expired) {
        final refreshToken = await sharedPrefs.getString(
          AppConstants.refreshTokenKey,
        );

        if (refreshToken == null || refreshToken.isEmpty) {
          return handler.reject(
            DioException(
              requestOptions: options,
              response: Response(
                statusCode: 401,
                requestOptions: options,
                data: {"message": 'Refresh token is missing'},
              ),
            ),
            true,
          );
        }

        final response = await _refreshToken(refreshToken: refreshToken);

        if (response.statusCode.toString().startsWith("2") == false) {
          return handler.reject(
            DioException(
              requestOptions: options,
              response: Response(
                statusCode: response.statusCode,
                requestOptions: options,
                data: {
                  "message": response.statusCode == 401
                      ? 'Token has expired'
                      : 'Something went wrong making network request',
                },
              ),
            ),
            true,
          );
        }

        final newAccessToken = response.data['accessToken'] as String;

        await sharedPrefs.setString(
          AppConstants.accessTokenKey,
          newAccessToken,
        );

        options.headers["Authorization"] = "Bearer $newAccessToken";
      } else {
        options.headers["Authorization"] = "Bearer $accessToken";
      }
    }

    super.onRequest(options, handler);
  }

  @override
  Future onError(DioException err, ErrorInterceptorHandler handler) async {
    final status = err.response?.statusCode ?? 500;

    if (status == 401) {
      _logoutAndRedirect();
    }

    super.onError(err, handler);
  }

  Future<Response> _refreshToken({required String refreshToken}) async {
    try {
      final dio = Dio(
        BaseOptions(
          baseUrl: appConfiguration.value.baseUrl,
          sendTimeout: const Duration(seconds: 30),
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
          receiveDataWhenStatusError: true,
        ),
      );

      final response = await dio.post(
        "/refresh-token",
        data: {"refreshToken": refreshToken},
      );

      return response;
    } catch (e) {
      AppHelpers.printToLog(
        "Could not refresh token::::: =====> \n ${e.toString()}",
        isError: true,
      );

      int statusCode = 400;

      if (e is DioException && e.response?.statusCode != null) {
        statusCode = e.response!.statusCode!;
      }

      return Response(statusCode: statusCode, requestOptions: RequestOptions());
    }
  }

  void _logoutAndRedirect() {
    // Ensure we're on main isolate and have context
    final context = AppRoutes.navigatorKey.currentContext;

    if (context != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        //Push to login screen
      });
    }
  }
}
