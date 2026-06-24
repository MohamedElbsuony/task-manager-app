import 'dart:math';

import 'package:flutter/material.dart';

/// A helper class for managing splash screen related constants and utilities.
/// This includes durations for delays and animations, as well as a custom painter for the splash reveal effect.
/// The `SplashRevealPainter` class is responsible for drawing a circular reveal effect based on the provided progress and color.
/// The constants defined in this class can be used throughout the splash screen implementation to maintain consistency and ease of maintenance.

const splashDelay = Duration(milliseconds: 1500);
const animationDuration = Duration(milliseconds: 700);
const navigationDelay = Duration(milliseconds: 500);

/// A custom painter for creating a splash reveal effect.
/// This painter draws a circle that expands from the center of the screen based on the provided progress value.
/// The color of the circle can be customized through the `color` parameter. The `shouldRepaint` method ensures that the painter only repaints when necessary, optimizing performance.

class SplashRevealPainter extends CustomPainter {
  final double progress;
  final Color color;
  SplashRevealPainter(this.progress, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    double maxRadius = sqrt(
      size.width * size.width + size.height * size.height,
    );
    canvas.drawCircle(size.center(Offset.zero), maxRadius * progress, paint);
  }

  @override
  bool shouldRepaint(covariant SplashRevealPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
