import 'package:flutter/material.dart';

import '../palette/app_palette.dart';
import 'background_states.dart';

class AppSemanticColors {
  final Brightness brightness;

  const AppSemanticColors(this.brightness);

  bool get isDark => brightness == Brightness.dark;

  // ================= DEFAULT =================

  BackgroundSemanticGroup get bgDefault => BackgroundSemanticGroup(
    normal: isDark
        ? BackgroundStateColors(
            defaultColor: AppPalette.neutral900,
            hovered: AppPalette.neutral800,
            pressed: AppPalette.neutral700,
            focused: AppPalette.neutral900,
            loading: AppPalette.neutral700,
          )
        : BackgroundStateColors(
            defaultColor: AppPalette.neutral100,
            hovered: AppPalette.neutral200,
            pressed: AppPalette.neutral300,
            focused: AppPalette.neutral100,
            loading: AppPalette.neutral300,
          ),
    invert: isDark
        ? BackgroundStateColors(
            defaultColor: AppPalette.neutral300,
            hovered: AppPalette.neutral200,
            pressed: AppPalette.neutral100,
            focused: AppPalette.neutral300,
            loading: AppPalette.neutral100,
          )
        : BackgroundStateColors(
            defaultColor: AppPalette.neutral700,
            hovered: AppPalette.neutral800,
            pressed: AppPalette.neutral900,
            focused: AppPalette.neutral700,
            loading: AppPalette.neutral900,
          ),
  );

  // ================= PRIMARY =================

  BackgroundSemanticGroup get bgPrimary => BackgroundSemanticGroup(
    normal: isDark
        ? BackgroundStateColors(
            defaultColor: AppPalette.primary300,
            hovered: AppPalette.primary200,
            pressed: AppPalette.primary100,
            focused: AppPalette.primary300,
            loading: AppPalette.primary100,
          )
        : BackgroundStateColors(
            defaultColor: AppPalette.primary500,
            hovered: AppPalette.primary800,
            pressed: AppPalette.primary900,
            focused: AppPalette.primary700,
            loading: AppPalette.primary900,
          ),
    invert: isDark
        ? BackgroundStateColors(
            defaultColor: AppPalette.primary900,
            hovered: AppPalette.primary800,
            pressed: AppPalette.primary700,
            focused: AppPalette.primary900,
            loading: AppPalette.primary700,
          )
        : BackgroundStateColors(
            defaultColor: AppPalette.primary50,
            hovered: AppPalette.primary100,
            pressed: AppPalette.primary300,
            focused: AppPalette.primary100,
            loading: AppPalette.primary300,
          ),
  );

  // ================= INFO =================

  BackgroundSemanticGroup get bgInfo => BackgroundSemanticGroup(
    normal: isDark
        ? BackgroundStateColors(
            defaultColor: AppPalette.primary300,
            hovered: AppPalette.primary200,
            pressed: AppPalette.primary100,
            focused: AppPalette.primary300,
            loading: AppPalette.primary100,
          )
        : BackgroundStateColors(
            defaultColor: AppPalette.primary700,
            hovered: AppPalette.primary800,
            pressed: AppPalette.primary900,
            focused: AppPalette.primary700,
            loading: AppPalette.primary900,
          ),
    invert: isDark
        ? BackgroundStateColors(
            defaultColor: AppPalette.blue900,
            hovered: AppPalette.blue800,
            pressed: AppPalette.blue700,
            focused: AppPalette.blue900,
            loading: AppPalette.blue700,
          )
        : BackgroundStateColors(
            defaultColor: AppPalette.blue100,
            hovered: AppPalette.blue200,
            pressed: AppPalette.blue300,
            focused: AppPalette.blue100,
            loading: AppPalette.blue300,
          ),
  );

  // ================= SUCCESS =================

  BackgroundSemanticGroup get bgSuccess => BackgroundSemanticGroup(
    normal: isDark
        ? BackgroundStateColors(
            defaultColor: AppPalette.green300,
            hovered: AppPalette.green200,
            pressed: AppPalette.green100,
            focused: AppPalette.green300,
            loading: AppPalette.green100,
          )
        : BackgroundStateColors(
            defaultColor: AppPalette.green700,
            hovered: AppPalette.green800,
            pressed: AppPalette.green900,
            focused: AppPalette.green700,
            loading: AppPalette.green900,
          ),
    invert: isDark
        ? BackgroundStateColors(
            defaultColor: AppPalette.green900,
            hovered: AppPalette.green800,
            pressed: AppPalette.green700,
            focused: AppPalette.green900,
            loading: AppPalette.green700,
          )
        : BackgroundStateColors(
            defaultColor: AppPalette.green100,
            hovered: AppPalette.green200,
            pressed: AppPalette.green300,
            focused: AppPalette.green100,
            loading: AppPalette.green300,
          ),
  );

  // ================= WARNING =================

  BackgroundSemanticGroup get bgWarning => BackgroundSemanticGroup(
    normal: isDark
        ? BackgroundStateColors(
            defaultColor: AppPalette.yellow300,
            hovered: AppPalette.yellow200,
            pressed: AppPalette.yellow100,
            focused: AppPalette.yellow300,
            loading: AppPalette.yellow100,
          )
        : BackgroundStateColors(
            defaultColor: AppPalette.yellow700,
            hovered: AppPalette.yellow800,
            pressed: AppPalette.yellow900,
            focused: AppPalette.yellow700,
            loading: AppPalette.yellow900,
          ),
    invert: isDark
        ? BackgroundStateColors(
            defaultColor: AppPalette.yellow900,
            hovered: AppPalette.yellow800,
            pressed: AppPalette.yellow700,
            focused: AppPalette.yellow900,
            loading: AppPalette.yellow700,
          )
        : BackgroundStateColors(
            defaultColor: AppPalette.yellow100,
            hovered: AppPalette.yellow200,
            pressed: AppPalette.yellow300,
            focused: AppPalette.yellow100,
            loading: AppPalette.yellow300,
          ),
  );

  // ================= ERROR =================

  BackgroundSemanticGroup get bgError => BackgroundSemanticGroup(
    normal: isDark
        ? BackgroundStateColors(
            defaultColor: AppPalette.red300,
            hovered: AppPalette.red200,
            pressed: AppPalette.red100,
            focused: AppPalette.red300,
            loading: AppPalette.red100,
          )
        : BackgroundStateColors(
            defaultColor: AppPalette.red700,
            hovered: AppPalette.red800,
            pressed: AppPalette.red900,
            focused: AppPalette.red700,
            loading: AppPalette.red900,
          ),
    invert: isDark
        ? BackgroundStateColors(
            defaultColor: AppPalette.red900,
            hovered: AppPalette.red800,
            pressed: AppPalette.red700,
            focused: AppPalette.red900,
            loading: AppPalette.red700,
          )
        : BackgroundStateColors(
            defaultColor: AppPalette.red100,
            hovered: AppPalette.red200,
            pressed: AppPalette.red300,
            focused: AppPalette.red100,
            loading: AppPalette.red300,
          ),
  );
  // ================= TEXT =================

  TextSemanticGroup get text => isDark
      ? TextSemanticGroup(
          base: AppPalette.neutral950,
          defaultColor: AppPalette.white,
          primary: AppPalette.primary300,
          info: AppPalette.blue300,
          success: AppPalette.green300,
          warning: AppPalette.yellow300,
          error: AppPalette.red300,
          placeholder: AppPalette.neutral500,
          caption: AppPalette.neutral400,
          link: AppPalette.blue300,
          visited: AppPalette.blue400,
          loading: AppPalette.neutral300,
          disabled: AppPalette.neutral600,
        )
      : TextSemanticGroup(
          base: AppPalette.white,
          primary: AppPalette.primary700,
          defaultColor: AppPalette.neutral950,
          info: AppPalette.blue700,
          success: AppPalette.green700,
          warning: AppPalette.yellow700,
          error: AppPalette.red700,
          placeholder: AppPalette.neutral500,
          caption: AppPalette.neutral600,
          link: AppPalette.blue700,
          visited: AppPalette.blue800,
          loading: AppPalette.neutral700,
          disabled: AppPalette.neutral400,
        );

  // ================= TEXT INVERT =================

  TextSemanticGroup get textInvert => isDark
      ? TextSemanticGroup(
          base: AppPalette.white,
          defaultColor: AppPalette.neutral950,
          primary: AppPalette.primary900,
          info: AppPalette.blue900,
          success: AppPalette.green900,
          warning: AppPalette.yellow900,
          error: AppPalette.red900,
          placeholder: AppPalette.neutral500,
          caption: AppPalette.neutral900,
          link: AppPalette.blue900,
          visited: AppPalette.blue800,
          loading: AppPalette.neutral900,
          disabled: AppPalette.neutral600,
        )
      : TextSemanticGroup(
          base: AppPalette.neutral950,
          primary: AppPalette.primary100,
          defaultColor: AppPalette.white,
          info: AppPalette.blue100,
          success: AppPalette.green100,
          warning: AppPalette.yellow100,
          error: AppPalette.red100,
          placeholder: AppPalette.neutral500,
          caption: AppPalette.neutral100,
          link: AppPalette.blue100,
          visited: AppPalette.blue200,
          loading: AppPalette.neutral200,
          disabled: AppPalette.neutral300,
        );
  // ================= BORDER =================

  BorderSemanticGroup get border => isDark
      ? BorderSemanticGroup(
          base: AppPalette.neutral950,
          defaultColor: AppPalette.neutral600,
          primary: AppPalette.primary300,
          info: AppPalette.blue300,
          success: AppPalette.green300,
          warning: AppPalette.yellow300,
          error: AppPalette.red300,
          ring: AppPalette.blue700,
          disabled: AppPalette.neutral600,
        )
      : BorderSemanticGroup(
          base: AppPalette.white,
          defaultColor: AppPalette.neutral400,
          primary: AppPalette.primary700,
          info: AppPalette.blue700,
          success: AppPalette.green700,
          warning: AppPalette.yellow700,
          error: AppPalette.red700,
          ring: AppPalette.blue300,
          disabled: AppPalette.neutral300,
        );
}
