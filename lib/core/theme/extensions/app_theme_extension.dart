import 'package:flutter/material.dart';

import '../semantic/app_semantic_colors.dart';

@immutable
class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  final AppSemanticColors semantic;

  const AppThemeExtension({required this.semantic});

  @override
  AppThemeExtension copyWith({AppSemanticColors? semantic}) {
    return AppThemeExtension(semantic: semantic ?? this.semantic);
  }

  @override
  AppThemeExtension lerp(ThemeExtension<AppThemeExtension>? other, double t) {
    return this;
  }
}

extension AppThemeX on BuildContext {
  AppSemanticColors get colors =>
      Theme.of(this).extension<AppThemeExtension>()!.semantic;
}
