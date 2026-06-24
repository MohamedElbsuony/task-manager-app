import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_manager/core/di/dio_instance.dart';
import 'package:task_manager/core/di/injection_container.dart';
import 'package:task_manager/core/network/base_api_service.dart';
import 'package:task_manager/core/routing/app_router.dart';
import 'package:task_manager/core/routing/guards/auth_guards.dart';
import 'package:task_manager/core/routing/services/auth_service.dart';
import 'package:task_manager/core/storage/base_local_storage.dart';
import 'package:task_manager/core/storage/secure_storage.dart';
import 'package:task_manager/core/storage/shared_prefs_storage.dart'; 

Future<void> registerExternal() async {
  // Dio
  sl.registerLazySingleton<Dio>(() {
    return DioInstance.create();
  });

  // SharedPreferences
  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => prefs);

  // Secure Storage
  sl.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );
  sl.registerLazySingleton<BaseLocalStorage>(
    () => SharedPrefsStorage(sl<SharedPreferences>()),
  );

  sl.registerLazySingleton<BaseLocalStorage>(
    () => SecureStorage(sl<FlutterSecureStorage>()),
    instanceName: 'secure',
  );

  // API
  sl.registerLazySingleton<BaseApiService>(() => BaseApiServiceImpl(sl<Dio>()));

  // app router
  sl.registerLazySingleton<AuthService>(() => AuthService());
  sl.registerLazySingleton<AuthGuard>(() => AuthGuard(sl<AuthService>()));

  sl.registerLazySingleton<AppRouter>(
    () => AppRouter(sl<AuthGuard>(), sl<AuthService>()),
  );
 
}
