import 'package:flutter/material.dart';

class MyRouteObserver extends NavigatorObserver {
  @override
  void didPush(Route route, Route? previousRoute) {
    debugPrint("PUSH: ${route.settings.name}");
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    debugPrint("POP: ${route.settings.name}");
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    debugPrint("REPLACE: ${newRoute?.settings.name}");
  }
}
