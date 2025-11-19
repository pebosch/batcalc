import 'package:flutter/material.dart';
import '../widgets/pantalla_display.dart';
import '../widgets/boton_calculadora.dart';
import '../logica/logica_calculadora.dart';

class PantallaCalculadora extends StatefulWidget {
  final VoidCallback onCambiarTema;
  final bool esTemaOscuro;

  const PantallaCalculadora({
    super.key,
    required this.onCambiarTema,
    required this.esTemaOscuro,
  });

  @override
  State<PantallaCalculadora> createState() => _PantallaCalculadoraState();
}

class _PantallaCalculadoraState extends State<PantallaCalculadora> {
  final LogicaCalculadora logica = LogicaCalculadora();

  final List<String> botones = [
    'CE',
    '%',
    '⌫',
    '÷',
    '7',
    '8',
    '9',
    '×',
    '4',
    '5',
    '6',
    '−',
    '1',
    '2',
    '3',
    '+',
    '+/−',
    '0',
    '.',
    '=',
  ];

  @override
  Widget build(BuildContext context) {
    final bool esOscuro = widget.esTemaOscuro;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 8),

            GestureDetector(
              onTap: widget.onCambiarTema,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Image.asset(
                  'assets/batman.png',
                  width: 144,
                  height: 144,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: PantallaDisplay(
                texto: logica.expresion,
                esTemaOscuro: esOscuro,
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: GridView.builder(
                  itemCount: botones.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.05,
                  ),
                  itemBuilder: (context, index) {
                    final texto = botones[index];
                    final esOperador = [
                      '÷',
                      '×',
                      '−',
                      '+',
                      '=',
                      '%',
                    ].contains(texto);

                    return BotonCalculadora(
                      texto: texto,
                      esOperacion: esOperador,
                      esTemaOscuro: esOscuro,
                      onTap: () {
                        setState(() {
                          logica.presionarBoton(texto);
                        });
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
