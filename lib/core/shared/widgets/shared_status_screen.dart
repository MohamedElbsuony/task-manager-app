import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task_manager/core/theme/app_typography.dart';
import 'package:task_manager/core/theme/extensions/app_theme_extension.dart';
import 'package:task_manager/core/theme/palette/app_palette.dart';
import 'package:task_manager/core/utils/images_manager/assets_images.dart';
import 'package:task_manager/core/utils/images_manager/image_handler.dart';

enum StatusType { success, error, warning }

class StatusOverlayWidget extends StatelessWidget {
  final StatusType statusType;
  final String title;
  final String description;
  final String buttonText;
  final VoidCallback onPressedButton;

  const StatusOverlayWidget({
    super.key,
    required this.statusType,
    required this.title,
    required this.description,
    required this.buttonText,
    required this.onPressedButton,
  });

  @override
  Widget build(BuildContext context) {
    final imageTarget = statusType == StatusType.success
        ? AssetsImages.successMark
        : statusType == StatusType.error
        ? AssetsImages.errorMark
        : AssetsImages.warningMark;
    return Scaffold(
      body: Container(
        color: AppPalette.white,
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 40.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ImageHandler.load(
              height: 100.h,
              width: 100.w,
              imageTarget,
              sourceType: ImageSourceType.asset,
            ),
            SizedBox(height: 35.h),
            Text(
              title,
              textAlign: TextAlign.center,
              style: context.textStyles.text2XlBold,
            ),
            SizedBox(height: 12.h),
            Text(
              description,
              textAlign: TextAlign.center,
              style: context.textStyles.textBaseRegular.copyWith(
                color: context.colors.text.placeholder,
              ),
            ),
            SizedBox(height: 50.h),
            ElevatedButton(onPressed: onPressedButton, child: Text(buttonText)),
          ],
        ),
      ),
    );
  }
}

///  A utility class to show status screens (success, error, warning) as overlays.
/// This class provides a method to display a status screen with a title, description, and a primary action button.
/// The status screen is displayed as a general dialog, and it can be customized based on the type of status (success, error, warning) by providing different images and styles.
/// Example usage:
/// ```dart
/// AppAlerts.showStatusScreen(
///   context,
///   title: "Profile Updated",
///   description: "Your profile has been updated successfully.",
///   buttonText: "Go to Home",
///   type: StatusType.success,
///   onPrimaryPressed: () {
///      Navigate to home screen
///   },
/// );
/// ```
///

class AppAlerts {
  static void showStatusScreen(
    BuildContext context, {
    required StatusType type,
    required String title,
    required String description,
    required String buttonText,
    required VoidCallback onPrimaryPressed,
  }) {
    showGeneralDialog(
      context: context,
      barrierDismissible: false,
      pageBuilder: (context, anim1, anim2) {
        return StatusOverlayWidget(
          statusType: type,
          title: title,
          description: description,
          buttonText: buttonText,
          onPressedButton: onPrimaryPressed,
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return FadeTransition(opacity: anim1, child: child);
      },
    );
  }
}
