import 'package:flutter/material.dart';

class BackgroundStateColors {
  final Color defaultColor;
  final Color hovered;
  final Color pressed;
  final Color focused;
  final Color loading;

  const BackgroundStateColors({
    required this.defaultColor,
    required this.hovered,
    required this.pressed,
    required this.focused,
    required this.loading,
  });
}

class BackgroundSemanticGroup {
  final BackgroundStateColors normal;
  final BackgroundStateColors invert;

  const BackgroundSemanticGroup({required this.normal, required this.invert});
}

class TextSemanticGroup {
  final Color primary;
  final Color base;
  final Color defaultColor;
  final Color info;
  final Color success;
  final Color warning;
  final Color error;
  final Color placeholder;
  final Color caption;
  final Color link;
  final Color visited;
  final Color loading;
  final Color disabled;

  const TextSemanticGroup({
    required this.primary,
    required this.base,
    required this.defaultColor,
    required this.info,
    required this.success,
    required this.warning,
    required this.error,
    required this.placeholder,
    required this.caption,
    required this.link,
    required this.visited,
    required this.loading,
    required this.disabled,
  });
}

class BorderSemanticGroup {
  final Color base;
  final Color defaultColor;
  final Color primary;
  final Color info;
  final Color success;
  final Color warning;
  final Color error;
   final Color ring;
   final Color disabled;

  const BorderSemanticGroup({
    required this.base,
    required this.defaultColor,
    required this.info,
    required this.primary,
    required this.success,
    required this.warning,
    required this.error,
    required this.ring,
    required this.disabled,
  });
}
