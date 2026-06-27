import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../routing.dart';

class AuthGuard {
  final AuthService authService;
  AuthGuard(this.authService);

  String? call(BuildContext context, GoRouterState state) {
    final loggedIn = authService.loggedIn;

    // If not logged in and not on login/register, go to login
    if (!loggedIn &&
        state.fullPath != RoutePaths.login &&
        state.fullPath != RoutePaths.register) {
      return RoutePaths.login;
    }

    // If already logged in and visiting login or register, go to home
    if (loggedIn &&
        (state.fullPath == RoutePaths.login ||
            state.fullPath == RoutePaths.register)) {
      return RoutePaths.home;
    }

    return null;
  }
}
