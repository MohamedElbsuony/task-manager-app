import 'dart:developer';

import 'package:flutter/services.dart';

class AppSettings {
  static const _channel = MethodChannel('com.dafa.tllex/settings');

  static Future<void> openLocationSettings() async {
    try {
      await _channel.invokeMethod('openLocationSettings');
    } on PlatformException catch (e) {
      log("Failed to open settings: ${e.message}");
    }
  }
}
