import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppSpacing {
  static double s0 = 0.0.sp;
  static double s0_5 = 2.0;
  static double px = 1.0.sp;
  static double s1 = 4.0.sp;
  static double s1_5 = 6.0.sp;
  static double s2 = 8.0.sp;
  static double s2_5 = 10.0.sp;
  static double s3 = 12.0.sp;
  static double s3_5 = 14.0.sp;
  static double s4 = 16.0.sp;
  static double s5 = 20.0.sp;
  static double s6 = 24.0.sp;
  static double s7 = 28.0.sp;
  static double s8 = 32.0.sp;
  static double s9 = 36.0.sp;
  static double s10 = 40.0.sp;
  static double s11 = 44.0.sp;
  static double s12 = 48.0.sp;
  static double s14 = 56.0.sp;
  static double s16 = 64.0.sp;
  static double s20 = 80.0.sp;
  static double s24 = 96.0.sp;
  static double s28 = 112.0.sp;
  static double s32 = 128.0.sp;
  static double s36 = 144.0.sp;
  static double s40 = 160.0.sp;
  static double s44 = 176.0.sp;
  static double s48 = 192.0.sp;
  static double s52 = 208.0.sp;
  static double s56 = 224.0.sp;
  static double s60 = 240.0.sp;
  static double s64 = 256.0.sp;
  static double s72 = 288.0.sp;
  static double s80 = 320.0.sp;
  static double s96 = 384.0.sp;
}

class SpacingValues {
  const SpacingValues();

  double get s0 => AppSpacing.s0;
  double get px => AppSpacing.px;
  double get s0_5 => AppSpacing.s0_5;
  double get s1 => AppSpacing.s1;
  double get s1_5 => AppSpacing.s1_5;
  double get s2 => AppSpacing.s2;
  double get s2_5 => AppSpacing.s2_5;
  double get s3 => AppSpacing.s3;
  double get s3_5 => AppSpacing.s3_5;
  double get s4 => AppSpacing.s4;
  double get s5 => AppSpacing.s5;
  double get s6 => AppSpacing.s6;
  double get s7 => AppSpacing.s7;
  double get s8 => AppSpacing.s8;
  double get s9 => AppSpacing.s9;
  double get s10 => AppSpacing.s10;
  double get s11 => AppSpacing.s11;
  double get s12 => AppSpacing.s12;
  double get s14 => AppSpacing.s14;
  double get s16 => AppSpacing.s16;
  double get s20 => AppSpacing.s20;
  double get s24 => AppSpacing.s24;
  double get s28 => AppSpacing.s28;
  double get s32 => AppSpacing.s32;
  double get s36 => AppSpacing.s36;
  double get s40 => AppSpacing.s40;
  double get s44 => AppSpacing.s44;
  double get s48 => AppSpacing.s48;
  double get s52 => AppSpacing.s52;
  double get s56 => AppSpacing.s56;
  double get s60 => AppSpacing.s60;
  double get s64 => AppSpacing.s64;
  double get s72 => AppSpacing.s72;
  double get s80 => AppSpacing.s80;
  double get s96 => AppSpacing.s96;
}

extension SpacingExtension on BuildContext {
  SpacingValues get spacing => const SpacingValues();
}
