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
    final background = esTemaOscuro
        ? const Color(0xFF10141C)
        : const Color(0xFFF8FAFC);
    final colorTexto = esTemaOscuro
        ? const Color(0xFFFFC107)
        : const Color(0xFF111318);
    final border = esTemaOscuro
        ? const Color(0xFF272D38)
        : const Color(0xFFD4DAE3);

    return Container(
      width: double.infinity,
      height: 116,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      alignment: Alignment.bottomRight,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: border),
        boxShadow: [
          BoxShadow(
            color: esTemaOscuro
                ? const Color(0xAA000000)
                : const Color(0x1A42526C),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        reverse: true,
        child: Text(
          _formatear(texto.isEmpty ? '0' : texto),
          textAlign: TextAlign.right,
          style: TextStyle(
            color: colorTexto,
            fontSize: 42,
            height: 1,
            fontWeight: FontWeight.w600,
            letterSpacing: 0,
          ),
        ),
      ),
    );
  }
}
