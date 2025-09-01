import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import '../../CommonFunctions/firebase_error_log.dart';
import 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(const ThemeState());

  void initTheme() {
    try {
      final Brightness platformBrightness = WidgetsBinding.instance.platformDispatcher.platformBrightness;
      emit(state.copyWith(isDarkMode: platformBrightness == Brightness.dark));
    } catch (e, s) {
      FirebaseErrorLogger.logError(e, s, hint: 'initTheme');
    }
  }

  void toggleTheme() {
    try {
      emit(state.copyWith(isDarkMode: !state.isDarkMode));
    } catch (e, s) {
      FirebaseErrorLogger.logError(e, s, hint: 'toggleTheme');
    }
  }
}


