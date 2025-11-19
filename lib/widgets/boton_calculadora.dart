import 'package:flutter/material.dart';

class BotonCalculadora extends StatefulWidget {
  final String texto;
  final bool esOperacion;
  final bool esTemaOscuro;
  final VoidCallback onTap;

  const BotonCalculadora({
    super.key,
    required this.texto,
    required this.esOperacion,
    required this.esTemaOscuro,
    required this.onTap,
  });

  @override
  State<BotonCalculadora> createState() => _BotonCalculadoraState();
}

class _BotonCalculadoraState extends State<BotonCalculadora>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animScale;

  bool get esBotonAmarillo =>
      widget.texto == 'CE' || widget.texto == '⌫' || widget.texto == '%';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );

    _animScale = Tween<double>(
      begin: 1.0,
      end: 0.92,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _controller.reverse();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTap() {
    _controller.forward();
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    final Color fondoOscuro = Colors.black;
    final Color fondoClaro = Colors.white;

    final Color fondoOperacionOscuro = const Color(0xFFFFD700);
    final Color fondoOperacionClaro = Colors.black;

    final bool usarFondoAmarillo = esBotonAmarillo || widget.esOperacion;

    final Color fondo = usarFondoAmarillo
        ? (widget.esTemaOscuro ? fondoOperacionOscuro : fondoOperacionClaro)
        : (widget.esTemaOscuro ? fondoOscuro : fondoClaro);

    final Color textoColor = usarFondoAmarillo
        ? (widget.esTemaOscuro ? Colors.black : Colors.white)
        : (widget.esTemaOscuro ? Colors.white : Colors.black);

    List<BoxShadow> sombras = [];
    if (widget.esTemaOscuro) {
      sombras = [
        BoxShadow(
          color: Colors.black87,
          offset: const Offset(6, 6),
          blurRadius: 8,
        ),
        BoxShadow(
          color: Colors.grey.shade800,
          offset: const Offset(-4, -4),
          blurRadius: 6,
        ),
      ];
    } else {
      sombras = [
        const BoxShadow(
          color: Color(0xFFBEBEBE),
          offset: Offset(6, 6),
          blurRadius: 8,
        ),
        const BoxShadow(
          color: Colors.white,
          offset: Offset(-6, -6),
          blurRadius: 8,
        ),
      ];
    }

    return ScaleTransition(
      scale: _animScale,
      child: GestureDetector(
        onTap: _onTap,
        child: Container(
          decoration: BoxDecoration(
            color: fondo,
            borderRadius: BorderRadius.circular(14),
            boxShadow: sombras,
          ),
          child: Center(
            child: Text(
              widget.texto,
              style: TextStyle(
                color: textoColor,
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
