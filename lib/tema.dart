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
  scaffoldBackgroundColor: Colors.black,
  useMaterial3: false,
  colorScheme: ColorScheme.dark(
    primary: Colors.yellow,
    onPrimary: Colors.black,
    surface: Colors.grey.shade900,
    onSurface: Colors.yellow,
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.yellow),
    bodyMedium: TextStyle(color: Colors.yellow),
  ),
);

final ThemeData temaClaro = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: Colors.white,
  useMaterial3: false,
  colorScheme: ColorScheme.light(
    primary: Colors.black,
    onPrimary: Colors.white,
    surface: Colors.grey.shade200,
    onSurface: Colors.black,
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.black),
    bodyMedium: TextStyle(color: Colors.black),
  ),
);
