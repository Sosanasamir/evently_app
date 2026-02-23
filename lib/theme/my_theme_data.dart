import 'package:flutter/material.dart';

class MyThemeData {
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: Color.fromRGBO(14, 58, 153, 1),
      onPrimary: Color(0xFF7B7B7B),
      secondary: Colors.black,
      onSecondary: Colors.white,
      error: Colors.red,
      onError: Colors.white,
      surface: Color(0xFFF2FEFE),
      onSurface: Colors.white,
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(
        fontWeight: FontWeight.bold,
        decoration: TextDecoration.underline,
        fontSize: 20,
        color: Color.fromRGBO(14, 58, 153, 1),
      ),
      bodySmall: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 14,
        color: Color.fromRGBO(14, 58, 153, 1),
      ),
      displayLarge: TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 20,
        color: Colors.white,
      ),
      displayMedium: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w500,
        fontSize: 16,
      ),
      displaySmall: TextStyle(
        color: Color.fromRGBO(14, 58, 153, 1),
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      showSelectedLabels: true,
      showUnselectedLabels: true,
    ),
    appBarTheme: AppBarTheme(backgroundColor: Colors.white, centerTitle: true),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Color.fromRGBO(0, 15, 48, 1),
    colorScheme: ColorScheme.dark(
      primary: Color.fromRGBO(14, 58, 153, 1),
      secondary: Colors.white,
      surface: Color(0xFF1E1E1E),
      onPrimary: Colors.white,
      onSecondary: Colors.black,
    ),
    textTheme: TextTheme(
      displayLarge: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),
      displayMedium: TextStyle(color: Colors.white70, fontSize: 16),
      displaySmall: TextStyle(
        color: Color.fromRGBO(14, 58, 153, 1),
        fontSize: 20,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      showSelectedLabels: true,
      showUnselectedLabels: true,
    ),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: Color.fromRGBO(0, 15, 48, 1),
    ),
  );
}
