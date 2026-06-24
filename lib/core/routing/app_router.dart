import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/routing/guards/auth_guards.dart';
import 'package:task_manager/core/routing/my_route_observer.dart';
import 'package:task_manager/core/routing/route_names.dart';
import 'package:task_manager/core/routing/route_paths.dart';
import 'package:task_manager/core/routing/services/auth_service.dart';
import 'package:task_manager/core/utils/router_helper.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  final AuthGuard authGuard;
  final AuthService authService;
  AppRouter(this.authGuard, this.authService);
  late final GoRouter router = GoRouter(
    initialLocation: RoutePaths.init,
    navigatorKey: navigatorKey,
    refreshListenable: authService,
    observers: [MyRouteObserver()],
    debugLogDiagnostics: true,
    routes: [
      
        GoRoute(
          path: RoutePaths.init,
          name: RouteNames.init,
          builder: (context, state) => const MainLayoutScreen(),
        ),
      
    ],
  );
}

class MainLayoutScreen extends StatelessWidget {
  const MainLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: const Placeholder());
  }
}
