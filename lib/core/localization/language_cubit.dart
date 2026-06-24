import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LanguageCubit extends Cubit<Locale> {
  LanguageCubit() : super(const Locale('en'));

  void changeLanguage(String code) {
    emit(Locale(code));
  }
}
abstract class LanguageState {
  static const en ='en';
  static const ar ='ar';
}