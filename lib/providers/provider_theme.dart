import 'package:flutter/material.dart';

class ProviderTheme extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.light;

  changeTheme(ThemeMode mode) {
    themeMode = mode;
    notifyListeners();
  }
}
