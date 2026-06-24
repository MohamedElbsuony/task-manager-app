import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/theme/app_radius.dart';
import 'package:task_manager/core/theme/extensions/app_theme_extension.dart';
import 'package:task_manager/core/theme/palette/app_palette.dart'; 

class BackButtonWidget extends StatefulWidget {
  final VoidCallback? onPressed;
  const BackButtonWidget({super.key, this.onPressed});

  @override
  State<BackButtonWidget> createState() => _BackButtonWidgetState();
}

class _BackButtonWidgetState extends State<BackButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppPalette.white,
        borderRadius: BorderRadius.circular(AppRadius.xxxl),
        border: Border.all(color: context.colors.border.disabled),
      ),
      child: IconButton(
        icon: Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 25.h,
          color: context.colors.bgPrimary.normal.focused,
        ),
        onPressed: widget.onPressed ?? () => context.pop(),
      ),
    );
  }
}
