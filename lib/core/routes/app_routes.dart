import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static final navigatorKey = GlobalKey<NavigatorState>();

  static final publicRoutes = [];

  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: "/",
    restorationScopeId: "root_restoration_scope_id",
    debugLogDiagnostics: true,
    errorBuilder: (context, state) {
      return Offstage();
    },
    redirect: (context, state) {
      return null;
    },
    routes: [],
  );
}
