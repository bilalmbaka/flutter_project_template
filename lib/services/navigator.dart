import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:wastemonie_mobile_app_v2/core/helpers/helpers.dart';
import 'package:wastemonie_mobile_app_v2/core/routes/app_routes.dart';

class AppNavigator {
  const AppNavigator();

  static Future<T?> push<T>({
    required BuildContext context,
    required String name,
    Map<String, dynamic> queryParams = const <String, dynamic>{},
    Object? arguments,
  }) {
    return context.pushNamed<T>(
      name,
      extra: arguments,
      queryParameters: queryParams,
    );
  }

  static void replace({
    required BuildContext context,
    required String name,
    String? stopRoute,
    Object? arguments,
    Map<String, String> queryParams = const <String, String>{},
  }) {
    return context.pushReplacementNamed(
      name,
      queryParameters: queryParams,
      extra: arguments,
    );
  }

  static void go({
    required BuildContext context,
    required String name,
    Map<String, dynamic> queryParam = const <String, dynamic>{},
    String? stopRoute,
    Object? arguments,
  }) async {
    return context.goNamed(name, extra: arguments, queryParameters: queryParam);
  }

  static void pop<T>({required BuildContext context, T? data}) async {
    context.pop<T>(data);
  }

  bool canPop({required BuildContext context}) {
    return context.canPop();
  }

  static void popUntil({
    required BuildContext context,
    required String name,
  }) async {
    try {
      while (context.canPop()) {
        // Check if we've reached the target route
        final topRoute =
            AppRoutes.router.routerDelegate.currentConfiguration.last;
        if (topRoute.matchedLocation == name || topRoute.route.name == name) {
          break;
        }

        context.pop();
      }
    } catch (e) {
      AppHelpers.printToLog('Error popping until $name: $e');
    }
  }

  static bool atTopOfStack({required String name}) {
    try {
      final topRoute = AppRoutes.router.state.topRoute;

      return topRoute?.name == name;
    } catch (e) {
      return false;
    }
  }

  static Uri fullRoute() {
    return AppRoutes.router.state.uri;
  }
}
