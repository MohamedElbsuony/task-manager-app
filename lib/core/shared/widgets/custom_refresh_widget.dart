import 'package:flutter/material.dart';
import 'package:task_manager/core/theme/extensions/app_theme_extension.dart';
import 'package:task_manager/core/theme/palette/app_palette.dart';
 
class CustomRefreshWidget extends StatelessWidget {
  final Widget child;
  final Future<void> Function() onRefresh;
  const CustomRefreshWidget({
    super.key,
    required this.child,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      backgroundColor: AppPalette.white,
      displacement: 20,
      edgeOffset: 20,
      color: context.colors.bgPrimary.normal.defaultColor,
      onRefresh: onRefresh,
      child: child,
    );
  }
}
