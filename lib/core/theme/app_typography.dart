import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTypography {
  AppTypography._();

  static const _family = 'Poppins';

  static TextStyle _style(double size, double lineHeight, FontWeight weight) {
    return TextStyle(
      fontFamily: _family,
      fontSize: size.sp,
      height: lineHeight.h / size.sp,
      fontWeight: weight,
    );
  }

  // ===== TEXT XS (12 / 16) =====
  static final textXsRegular = _style(12, 16, FontWeight.w400);
  static final textXsMedium = _style(12, 16, FontWeight.w500);
  static final textXsSemiBold = _style(12, 16, FontWeight.w600);
  static final textXsBold = _style(12, 16, FontWeight.w700);

  // ===== TEXT SM (14 / 20) =====
  static final textSmRegular = _style(14, 20, FontWeight.w400);
  static final textSmMedium = _style(14, 20, FontWeight.w500);
  static final textSmSemiBold = _style(14, 20, FontWeight.w600);
  static final textSmBold = _style(14, 20, FontWeight.w700);

  // ===== TEXT BASE (16 / 24) =====
  static final textBaseRegular = _style(16, 24, FontWeight.w400);
  static final textBaseMedium = _style(16, 24, FontWeight.w500);
  static final textBaseSemiBold = _style(16, 24, FontWeight.w600);
  static final textBaseBold = _style(16, 24, FontWeight.w700);

  // ===== TEXT LG (18 / 28) =====
  static final textLgRegular = _style(18, 28, FontWeight.w400);
  static final textLgMedium = _style(18, 28, FontWeight.w500);
  static final textLgSemiBold = _style(18, 28, FontWeight.w600);
  static final textLgBold = _style(18, 28, FontWeight.w700);

  // ===== TEXT XL (20 / 28) =====
  static final textXlRegular = _style(20, 28, FontWeight.w400);
  static final textXlMedium = _style(20, 28, FontWeight.w500);
  static final textXlSemiBold = _style(20, 28, FontWeight.w600);
  static final textXlBold = _style(20, 28, FontWeight.w700);

  // ===== TEXT 2XL (24 / 32) =====
  static final text2XlRegular = _style(24, 32, FontWeight.w400);
  static final text2XlMedium = _style(24, 32, FontWeight.w500);
  static final text2XlSemiBold = _style(24, 32, FontWeight.w600);
  static final text2XlBold = _style(24, 32, FontWeight.w700);

  // ===== TEXT 3XL (30 / 36) =====
  static final text3XlRegular = _style(30, 36, FontWeight.w400);
  static final text3XlMedium = _style(30, 36, FontWeight.w500);
  static final text3XlSemiBold = _style(30, 36, FontWeight.w600);
  static final text3XlBold = _style(30, 36, FontWeight.w700);

  // ===== TEXT 4XL (36 / 40) =====
  static final text4XlRegular = _style(36, 40, FontWeight.w400);
  static final text4XlMedium = _style(36, 40, FontWeight.w500);
  static final text4XlSemiBold = _style(36, 40, FontWeight.w600);
  static final text4XlBold = _style(36, 40, FontWeight.w700);

  // ===== TEXT 5XL (48 / 48) =====
  static final text5XlRegular = _style(48, 48, FontWeight.w400);
  static final text5XlMedium = _style(48, 48, FontWeight.w500);
  static final text5XlSemiBold = _style(48, 48, FontWeight.w600);
  static final text5XlBold = _style(48, 48, FontWeight.w700);

  // ===== TEXT 6XL (60 / 60) =====
  static final text6XlRegular = _style(60, 60, FontWeight.w400);
  static final text6XlMedium = _style(60, 60, FontWeight.w500);
  static final text6XlSemiBold = _style(60, 60, FontWeight.w600);
  static final text6XlBold = _style(60, 60, FontWeight.w700);

  // ===== TEXT 7XL (72 / 72) =====
  static final text7XlRegular = _style(72, 72, FontWeight.w400);
  static final text7XlMedium = _style(72, 72, FontWeight.w500);
  static final text7XlSemiBold = _style(72, 72, FontWeight.w600);
  static final text7XlBold = _style(72, 72, FontWeight.w700);

  // ===== TEXT 8XL (96 / 96) =====
  static final text8XlRegular = _style(96, 96, FontWeight.w400);
  static final text8XlMedium = _style(96, 96, FontWeight.w500);
  static final text8XlSemiBold = _style(96, 96, FontWeight.w600);
  static final text8XlBold = _style(96, 96, FontWeight.w700);

  // ===== TEXT 9XL (128 / 128) =====
  static final text9XlRegular = _style(128, 128, FontWeight.w400);
  static final text9XlMedium = _style(128, 128, FontWeight.w500);
  static final text9XlSemiBold = _style(128, 128, FontWeight.w600);
  static final text9XlBold = _style(128, 128, FontWeight.w700);
}

// ================= Extensions =================

// ================= Extension =================
extension AppTextThemeX on TextTheme {
  // XS
  TextStyle get textXsRegular => AppTypography.textXsRegular;
  TextStyle get textXsMedium => AppTypography.textXsMedium;
  TextStyle get textXsSemiBold => AppTypography.textXsSemiBold;
  TextStyle get textXsBold => AppTypography.textXsBold;

  // SM
  TextStyle get textSmRegular => AppTypography.textSmRegular;
  TextStyle get textSmMedium => AppTypography.textSmMedium;
  TextStyle get textSmSemiBold => AppTypography.textSmSemiBold;
  TextStyle get textSmBold => AppTypography.textSmBold;

  // BASE
  TextStyle get textBaseRegular => AppTypography.textBaseRegular;
  TextStyle get textBaseMedium => AppTypography.textBaseMedium;
  TextStyle get textBaseSemiBold => AppTypography.textBaseSemiBold;
  TextStyle get textBaseBold => AppTypography.textBaseBold;

  // LG
  TextStyle get textLgRegular => AppTypography.textLgRegular;
  TextStyle get textLgMedium => AppTypography.textLgMedium;
  TextStyle get textLgSemiBold => AppTypography.textLgSemiBold;
  TextStyle get textLgBold => AppTypography.textLgBold;

  // XL
  TextStyle get textXlRegular => AppTypography.textXlRegular;
  TextStyle get textXlMedium => AppTypography.textXlMedium;
  TextStyle get textXlSemiBold => AppTypography.textXlSemiBold;
  TextStyle get textXlBold => AppTypography.textXlBold;

  // 2XL
  TextStyle get text2XlRegular => AppTypography.text2XlRegular;
  TextStyle get text2XlMedium => AppTypography.text2XlMedium;
  TextStyle get text2XlSemiBold => AppTypography.text2XlSemiBold;
  TextStyle get text2XlBold => AppTypography.text2XlBold;

  // 3XL
  TextStyle get text3XlRegular => AppTypography.text3XlRegular;
  TextStyle get text3XlMedium => AppTypography.text3XlMedium;
  TextStyle get text3XlSemiBold => AppTypography.text3XlSemiBold;
  TextStyle get text3XlBold => AppTypography.text3XlBold;

  // 4XL
  TextStyle get text4XlRegular => AppTypography.text4XlRegular;
  TextStyle get text4XlMedium => AppTypography.text4XlMedium;
  TextStyle get text4XlSemiBold => AppTypography.text4XlSemiBold;
  TextStyle get text4XlBold => AppTypography.text4XlBold;

  // 5XL
  TextStyle get text5XlRegular => AppTypography.text5XlRegular;
  TextStyle get text5XlMedium => AppTypography.text5XlMedium;
  TextStyle get text5XlSemiBold => AppTypography.text5XlSemiBold;
  TextStyle get text5XlBold => AppTypography.text5XlBold;

  // 6XL
  TextStyle get text6XlRegular => AppTypography.text6XlRegular;
  TextStyle get text6XlMedium => AppTypography.text6XlMedium;
  TextStyle get text6XlSemiBold => AppTypography.text6XlSemiBold;
  TextStyle get text6XlBold => AppTypography.text6XlBold;

  // 7XL
  TextStyle get text7XlRegular => AppTypography.text7XlRegular;
  TextStyle get text7XlMedium => AppTypography.text7XlMedium;
  TextStyle get text7XlSemiBold => AppTypography.text7XlSemiBold;
  TextStyle get text7XlBold => AppTypography.text7XlBold;

  // 8XL
  TextStyle get text8XlRegular => AppTypography.text8XlRegular;
  TextStyle get text8XlMedium => AppTypography.text8XlMedium;
  TextStyle get text8XlSemiBold => AppTypography.text8XlSemiBold;
  TextStyle get text8XlBold => AppTypography.text8XlBold;

  // 9XL
  TextStyle get text9XlRegular => AppTypography.text9XlRegular;
  TextStyle get text9XlMedium => AppTypography.text9XlMedium;
  TextStyle get text9XlSemiBold => AppTypography.text9XlSemiBold;
  TextStyle get text9XlBold => AppTypography.text9XlBold;
}

extension TextThemeGetter on BuildContext {
  TextTheme get textStyles => Theme.of(this).textTheme;
}
