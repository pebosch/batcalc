import 'package:flutter/material.dart';

class PantallaDisplay extends StatelessWidget {
  final String texto;
  final bool esTemaOscuro;

  const PantallaDisplay({
    super.key,
    required this.texto,
    required this.esTemaOscuro,
  });

  String _formatear(String t) {
    return t
        .replaceAll('sqrt:', '√')
        .replaceAll(':pow2', '²')
        .replaceAll('*', '×')
        .replaceAll('/', '÷')
        .replaceAll('-', '−');
  }

  @override
  Widget build(BuildContext context) {
    final colorTexto = esTemaOscuro ? Colors.yellow : Colors.black;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        reverse: true,
        child: Text(
          _formatear(texto.isEmpty ? '0' : texto),
          textAlign: TextAlign.right,
          style: TextStyle(
            color: colorTexto,
            fontSize: 36,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
