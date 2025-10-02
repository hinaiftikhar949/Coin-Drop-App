import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier{
  
  bool _isDarkMode=false;
  //Getters
  bool get isDarkMode=>_isDarkMode;
  //Methods
  void toggleTheme(){
    _isDarkMode=!_isDarkMode;
    notifyListeners();
  }
ThemeData get currentTheme{
  return _isDarkMode?_darkTheme :_lightTheme;
}

}
 //  Light Theme
  final ThemeData _lightTheme = ThemeData(
        useMaterial3: false, 
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFFE9397D), 
      brightness: Brightness.light,
    ),
    appBarTheme: const AppBarTheme(
      
      surfaceTintColor: Colors.transparent, 
      backgroundColor: Color(0xFFE9397D),
      foregroundColor: Colors.white,
    ),
    sliderTheme: const SliderThemeData(
      activeTrackColor: Color(0xFFE9397D),
      thumbColor: Color(0xFFE9397D),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFE9397D),
        foregroundColor: Colors.white,
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Color(0xFFE9397D)),
      ),
    ),
  );

  //  Dark Theme
  final ThemeData _darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFFE9397D),
      brightness: Brightness.dark,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFE9397D),
      foregroundColor: Colors.white,
    ),
    sliderTheme: const SliderThemeData(
      activeTrackColor: Color(0xFFE9397D),
      thumbColor: Color(0xFFE9397D),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFE9397D),
        foregroundColor: Colors.white,
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Color(0xFFE9397D)),
      ),
    ),
  );
