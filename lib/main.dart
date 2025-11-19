import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'tema.dart';
import 'pantallas/pantalla_calculadora.dart';

void main() {
  runApp(const AppCalculadoraBatman());
}

class AppCalculadoraBatman extends StatelessWidget {
  const AppCalculadoraBatman({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TemaProvider>(
      create: (_) => TemaProvider(),
      child: Consumer<TemaProvider>(
        builder: (context, temaProv, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Calculadora Batman',
            theme: temaProv.temaActual,
            home: PantallaCalculadora(
              onCambiarTema: () => temaProv.cambiarTema(),
              esTemaOscuro: temaProv.esOscuro,
            ),
          );
        },
      ),
    );
  }
}
