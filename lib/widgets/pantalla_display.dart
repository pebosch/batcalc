import 'package:flutter/material.dart';

class PantallaDisplay extends StatelessWidget {
  final String texto;
  final bool esTemaOscuro;

  const PantallaDisplay({
    super.key,
    required this.texto,
    required this.esTemaOscuro,
  });

  @override
  Widget build(BuildContext context) {
    final colorTexto = esTemaOscuro ? Colors.yellow : Colors.black;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
      decoration: BoxDecoration(color: Colors.transparent),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        reverse: true,
        child: Text(
          texto.isEmpty ? '0' : texto,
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
