import 'package:flutter/material.dart';
import 'package:task_manager/core/theme/extensions/app_theme_extension.dart';
import 'package:task_manager/core/theme/palette/app_palette.dart';
import 'package:task_manager/core/theme/semantic/app_semantic_colors.dart';
 
class AppTheme {
  AppTheme._();

  static ThemeData light() {
    final semantic = AppSemanticColors(Brightness.light);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppPalette.scaffoldBackground,
      extensions: [AppThemeExtension(semantic: semantic)],
    );
  }

  static ThemeData dark() {
    final semantic = AppSemanticColors(Brightness.dark);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: semantic.bgDefault.invert.defaultColor,
      extensions: [AppThemeExtension(semantic: semantic)],
    );
  }
}
