import 'package:flutter/material.dart';
import 'package:scaffold/core/constants/app_constants.dart';
import 'package:scaffold/services/shared_pres_service.dart';

final themeViewModel = ValueNotifier<ThemeViewModel>(
  ThemeViewModel(sharedPrefsService: SharedPrefsService()),
);

class ThemeViewModel extends ChangeNotifier {
  final AbstractSharedPrefsService _sharedPrefsService;

  ThemeViewModel({required SharedPrefsService this._sharedPrefsService});

  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  void setThemeMode(ThemeMode themeMode) {
    _themeMode = themeMode;
    _sharedPrefsService.setString(AppConstants.themeModeKey, themeMode.name);
    notifyListeners();
  }

  Future<void> init() async {
    final themeMode = await _sharedPrefsService.getString(
      AppConstants.themeModeKey,
    );
    if (themeMode != null) {
      _themeMode = ThemeMode.values.firstWhere((e) => e.name == themeMode);
    }
    notifyListeners();
  }
}
