import 'package:flutter/material.dart';
import '../widgets/pantalla_display.dart';
import '../widgets/boton_calculadora.dart';
import '../services/services_calculadora.dart';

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
    'camera',
    'CE',
    'C',
    '⌫',

    '1/x',
    'x²',
    '√',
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

    final background = esOscuro
        ? const Color(0xFF080A0F)
        : const Color(0xFFE9EDF2);

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        toolbarHeight: 68,
        titleSpacing: 18,
        title: Row(
          children: [
            Image.asset('assets/mathbat.png', height: 28),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'BATMATH',
                  style: TextStyle(
                    color: esOscuro
                        ? const Color(0xFFF8FAFC)
                        : const Color(0xFF111318),
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0,
                  ),
                ),
                /*
                Text(
                  'BATMAN CALCULATOR',
                  style: TextStyle(
                    color: esOscuro
                        ? const Color(0xFFF8FAFC)
                        : const Color(0xFF111318),
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0,
                  ),
                ),
                */
                Text(
                  'Darkness meets precision',
                  style: TextStyle(
                    color: esOscuro
                        ? const Color(0xFF7C8594)
                        : const Color(0xFF697386),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0,
                  ),
                ),
                /*
                Text(
                  'Wayne Enterprises',
                  style: TextStyle(
                    color: esOscuro
                        ? const Color(0xFF7C8594)
                        : const Color(0xFF697386),
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0,
                  ),
                ),
                */
              ],
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: IconButton(
              tooltip: 'Cambiar tema',
              onPressed: widget.onCambiarTema,
              icon: Icon(
                esOscuro ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                color: esOscuro
                    ? const Color(0xFFFFC107)
                    : const Color(0xFF111318),
              ),
            ),
          ),
        ],
      ),

      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (logica.ultimaOperacion.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(right: 8, bottom: 6),
                      child: Text(
                        logica.ultimaOperacion,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16,
                          color: esOscuro
                              ? const Color(0xFF7C8594)
                              : const Color(0xFF697386),
                          letterSpacing: 0,
                        ),
                      ),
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
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
                child: GridView.builder(
                  itemCount: botones.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 9,
                    crossAxisSpacing: 9,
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
                      'C',
                      '1/x',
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
