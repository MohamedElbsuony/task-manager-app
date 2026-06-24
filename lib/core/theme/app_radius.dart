import 'package:flutter/widgets.dart';

class AppRadius {
  AppRadius._();

  // 🔹 Basic Radius Values
  static double none = 0.0;
  static double sm = 2.0;
  static double md = 4.0;
  static double lg = 6.0;
  static double xl = 8.0;
  static double xxl = 12.0;
  static double xxxl = 16.0;
  static double huge = 24.0;
  static double full = 9999.0;

  // 🔹 BorderRadius helpers
  static const BorderRadius radiusNone = BorderRadius.zero;

  static final BorderRadius radiusSm = BorderRadius.all(Radius.circular(sm));

  static final BorderRadius radiusMd = BorderRadius.all(Radius.circular(md));

  static final BorderRadius radiusLg = BorderRadius.all(Radius.circular(lg));

  static final BorderRadius radiusXl = BorderRadius.all(Radius.circular(xl));

  static final BorderRadius radius2xl = BorderRadius.all(Radius.circular(xxl));

  static final BorderRadius radius3xl = BorderRadius.all(Radius.circular(xxxl));

  static final BorderRadius radiusHuge = BorderRadius.all(
    Radius.circular(huge),
  );

  static final BorderRadius radiusFull = BorderRadius.all(
    Radius.circular(full),
  );
}

extension RadiusExtension on num {
  BorderRadius get br => BorderRadius.circular(toDouble());

  Radius get rad => Radius.circular(toDouble()); 
}
