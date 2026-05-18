import 'package:flutter/material.dart';
import '../widgets/pantalla_display.dart';
import '../widgets/boton_calculadora.dart';
import '../logica/logica_calculadora.dart';

class PantallaCalculadora extends StatefulWidget {
  final VoidCallback onCambiarTema;
  final bool esTemaOscuro;
  final Future<dynamic> Function()? onAbrirCamara;

  const PantallaCalculadora({
    super.key,
    required this.onCambiarTema,
    required this.esTemaOscuro,
    required this.onAbrirCamara,
  });

  @override
  State<PantallaCalculadora> createState() => _PantallaCalculadoraState();
}

class _PantallaCalculadoraState extends State<PantallaCalculadora> {
  final LogicaCalculadora logica = LogicaCalculadora();

  final List<String> botones = [
    // 🔹 FILA 1
    'camera', '√', 'x²', 'Ans',

    // 🔹 FILA 2
    'CE', '⌫', '%', '÷',

    // 🔹 FILA 3
    '7', '8', '9', '×',

    // 🔹 FILA 4
    '4', '5', '6', '+',

    // 🔹 FILA 5
    '1', '2', '3', '−',

    // 🔹 FILA 6
    '+/−', '0', '.', '=',
  ];

  void _handleTap(String texto) async {
    if (texto == 'camera') {
      final result = await widget.onAbrirCamara?.call();

      if (result != null && result is Map) {
        setState(() {
          logica.setOperacionCompleta(
            result["operacion"] ?? '',
            result["resultado"] ?? '',
          );
        });
      }
      return;
    }

    setState(() {
      if (texto == 'Ans') {
        logica.presionarBoton('Ans');
        return;
      }

      logica.presionarBoton(texto);
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool esOscuro = widget.esTemaOscuro;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: GestureDetector(
          onTap: widget.onCambiarTema,
          child: Image.asset('assets/batman.png', height: 42),
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (logica.ultimaOperacion.isNotEmpty)
                    Text(
                      logica.ultimaOperacion,
                      style: const TextStyle(fontSize: 20, color: Colors.grey),
                    ),

                  PantallaDisplay(
                    texto: logica.expresion,
                    esTemaOscuro: esOscuro,
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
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
                      '√',
                      'x²',
                      'Ans',
                      'camera',
                      'CE',
                      '⌫',
                      '+/−',
                    ].contains(texto);

                    return BotonCalculadora(
                      texto: texto,
                      esOperacion: esOperador,
                      esTemaOscuro: esOscuro,
                      onTap: () => _handleTap(texto),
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
