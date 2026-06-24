import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../routing.dart';

class AuthGuard {
  final AuthService authService;
  AuthGuard(this.authService);

  String? call(BuildContext context, GoRouterState state) {

    final loggedIn = authService.loggedIn;

    if (!loggedIn && state.fullPath != RoutePaths.login) {
      return RoutePaths.auth;
    }

    return null;
  }
}
