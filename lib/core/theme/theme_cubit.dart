import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final Box box;
  static const String themeKey = "app_theme";

  ThemeCubit(this.box) : super(ThemeMode.light) {
    _loadTheme();
  }

  void _loadTheme() {
    final savedTheme = box.get(themeKey);

    if (savedTheme == "dark") {
      emit(ThemeMode.dark);
    } else {
      emit(ThemeMode.light);
    }
  }

  void toggleTheme() {
    if (state == ThemeMode.light) {
      box.put(themeKey, "dark");
      emit(ThemeMode.dark);
    } else {
      box.put(themeKey, "light");
      emit(ThemeMode.light);
    }
  }
}
