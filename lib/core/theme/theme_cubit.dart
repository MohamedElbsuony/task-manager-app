import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/core/storage/storage_keys.dart';
import 'package:task_manager/core/storage/storage_service.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.light) {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final savedTheme = await StorageService.shared.getString(StorageKeys.themeMode);
    if (savedTheme == 'dark') {
      emit(ThemeMode.dark);
    } else {
      emit(ThemeMode.light);
    }
  }

  Future<void> toggleTheme() async {
    if (state == ThemeMode.light) {
      emit(ThemeMode.dark);
      await StorageService.shared.saveString(StorageKeys.themeMode, 'dark');
    } else {
      emit(ThemeMode.light);
      await StorageService.shared.saveString(StorageKeys.themeMode, 'light');
    }
  }
}
