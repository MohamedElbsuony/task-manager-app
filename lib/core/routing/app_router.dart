import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/routing/guards/auth_guards.dart';
import 'package:task_manager/core/routing/my_route_observer.dart';
import 'package:task_manager/core/routing/route_names.dart';
import 'package:task_manager/core/routing/route_paths.dart';
import 'package:task_manager/core/routing/services/auth_service.dart';
import 'package:task_manager/features/auth/presentation/ui/screens/auth_screen.dart';
import 'package:task_manager/features/auth/presentation/ui/screens/register_screen.dart';
import 'package:task_manager/features/home/presentation/ui/screens/home_screen.dart';
import 'package:task_manager/features/home/presentation/ui/screens/project_details_screen.dart';
import 'package:task_manager/features/layout_screen.dart';
import 'package:task_manager/features/profile/presentation/ui/screens/profile_screen.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  final AuthGuard authGuard;
  final AuthService authService;
  AppRouter(this.authGuard, this.authService);
  late final GoRouter router = GoRouter(
    initialLocation: RoutePaths.home,
    navigatorKey: navigatorKey,
    refreshListenable: authService,
    observers: [MyRouteObserver()],
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: RoutePaths.login,
        name: RouteNames.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.register,
        name: RouteNames.register,
        builder: (context, state) => const RegisterScreen(),
      ),

      ShellRoute(
        builder: (context, state, child) {
          return LayoutScreen(child: child);
        },
        routes: [
          GoRoute(
            path: RoutePaths.home,
            name: RouteNames.home,
            builder: (context, state) => const HomeScreen(),
            redirect: authGuard.call,
          ),
          GoRoute(
            path: RoutePaths.profile,
            name: RouteNames.profile,
            builder: (context, state) => const ProfileScreen(),
            redirect: authGuard.call,
          ),
          GoRoute(
            path: RoutePaths.projectDetails,
            name: RouteNames.projectDetails,
            builder: (context, state) {
              final data = state.extra as Map<String, dynamic>;
              final projectData = data['project'];
              return ProjectDetailsScreen(projectData: projectData);
            },
          ),
        ],
      ),
    ],
  );
}
