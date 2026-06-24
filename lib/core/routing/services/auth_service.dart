import 'package:flutter/material.dart';
import 'package:task_manager/core/storage/storage_keys.dart';
 
import '../../storage/storage_service.dart';

class AuthService extends ChangeNotifier {
  bool _loggedIn = false;
  bool get loggedIn => _loggedIn;

  Future<void> checkLogin() async {
    final token = await StorageService.secure.getString(
      StorageKeys.accessToken,
    );

    _loggedIn = token != null && token.isNotEmpty;
    notifyListeners();
  }

  Future<void> login() async {
    _loggedIn = true;
    notifyListeners();
  }

  Future<void> logout() async {
    await StorageService.clearAll();
    _loggedIn = false;
    notifyListeners();
  }
}
