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

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 90),
    );

    _animScale = Tween<double>(
      begin: 1.0,
      end: 0.94,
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
    final isDark = widget.esTemaOscuro;

    // 🎯 colores base
    final Color normalDark = Colors.black;
    final Color normalLight = Colors.white;

    final Color opDark = const Color(0xFFFFD700); // amarillo batman
    final Color opLight = Colors.black;

    final bool isOperation = widget.esOperacion;

    final Color background = isOperation
        ? (isDark ? opDark : opLight)
        : (isDark ? normalDark : normalLight);

    final Color textColor = isOperation
        ? (isDark ? Colors.black : Colors.white)
        : (isDark ? Colors.white : Colors.black);

    final List<BoxShadow> shadows = isDark
        ? [
            const BoxShadow(
              color: Colors.black87,
              offset: Offset(6, 6),
              blurRadius: 8,
            ),
            const BoxShadow(
              color: Colors.grey,
              offset: Offset(-3, -3),
              blurRadius: 6,
            ),
          ]
        : [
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

    return ScaleTransition(
      scale: _animScale,
      child: GestureDetector(
        onTap: _onTap,
        child: Container(
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(16),
            boxShadow: shadows,
          ),
          child: Center(
            child: widget.texto == 'camera'
                ? Icon(Icons.camera_alt, size: 26, color: textColor)
                : Text(
                    widget.texto,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
