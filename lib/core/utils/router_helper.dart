import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// A helper function to create a custom transition page for the routes.
/// This function takes a child widget and the current GoRouterState, and returns a CustomTransitionPage with a fade transition effect. The transition is defined in the transitionsBuilder, which uses a Fade
/// Transition to animate the child widget.
CustomTransitionPage transitionPage({
  required Widget child,
  required GoRouterState state,
}) => CustomTransitionPage(
  key: state.pageKey,
  child: child,
  transitionDuration: const Duration(milliseconds: 500),
  reverseTransitionDuration: const Duration(milliseconds: 400),
  transitionsBuilder: (context, animation, secondaryAnimation, child) {
    final curvedAnimation = CurvedAnimation(
      parent: animation,
      curve: Curves.easeInOutQuart,
    );
    return FadeTransition(opacity: curvedAnimation, child: child);
  },
);
