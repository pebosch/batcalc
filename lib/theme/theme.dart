import 'package:flutter/material.dart';

class TemaProvider extends ChangeNotifier {
  bool _esOscuro = true;

  bool get esOscuro => _esOscuro;

  ThemeData get temaActual => _esOscuro ? temaOscuro : temaClaro;

  void cambiarTema() {
    _esOscuro = !_esOscuro;
    notifyListeners();
  }
}

final ThemeData temaOscuro = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color(0xFF080A0F),
  useMaterial3: true,
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFFFFD700),
    onPrimary: Color(0xFF111318),
    secondary: Color(0xFF3B82F6),
    surface: Color(0xFF141821),
    onSurface: Color(0xFFF8FAFC),
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Color(0xFFF8FAFC)),
    bodyMedium: TextStyle(color: Color(0xFFF8FAFC)),
  ),
);

final ThemeData temaClaro = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: const Color(0xFFE9EDF2),
  useMaterial3: true,
  colorScheme: const ColorScheme.light(
    primary: Color(0xFF111318),
    onPrimary: Color(0xFFFFD700),
    secondary: Color(0xFF2563EB),
    surface: Color(0xFFF8FAFC),
    onSurface: Color(0xFF111318),
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Color(0xFF111318)),
    bodyMedium: TextStyle(color: Color(0xFF111318)),
  ),
);
