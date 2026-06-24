import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:task_manager/core/di/injection_container.dart';
import 'package:task_manager/core/storage/base_local_storage.dart';

class StorageService {
  static late BaseLocalStorage _shared;
  static late BaseLocalStorage _secure;

  // initialize once
  static Future<void> init() async {
    _shared = sl<BaseLocalStorage>(); // shared prefs
    _secure = sl<BaseLocalStorage>(instanceName: 'secure'); // secure
  }

  // getters
  static BaseLocalStorage get shared => _shared;
  static BaseLocalStorage get secure => _secure;

  // clear all
  static Future<void> clearAll() async {
    await _shared.clear();
    await _secure.clear();
    log("✅ All storage cleared");
  }
}

// extension for easy access
extension StorageServiceExtension on BuildContext {
  BaseLocalStorage get shared => StorageService.shared;
  BaseLocalStorage get secure => StorageService.secure;
  Future<void> clearStorage() => StorageService.clearAll();
}
