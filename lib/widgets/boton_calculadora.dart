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

    const normalDark = Color(0xFF181D26);
    const normalLight = Color(0xFFF8FAFC);

    const accent = Color(0xFFFFC107);

    final bool isOperation = widget.esOperacion;
    final bool isEquals = widget.texto == '=';
    final bool isCamera = widget.texto == 'camera';

    final Color background = isEquals || isCamera
        ? accent
        : isOperation
            ? (isDark ? const Color(0xFF252B36) : const Color(0xFFE6EAF0))
            : (isDark ? normalDark : normalLight);

    final Color textColor = isEquals || isCamera
        ? const Color(0xFF111318)
        : isOperation
            ? (isDark ? accent : const Color(0xFF111318))
            : (isDark ? const Color(0xFFF8FAFC) : const Color(0xFF111318));

    final borderColor = isEquals || isCamera
        ? accent
        : isOperation
            ? (isDark ? const Color(0xFF343C49) : const Color(0xFFD3D9E2))
            : (isDark ? const Color(0xFF2A303C) : const Color(0xFFE0E5EC));

    final List<BoxShadow> shadows = [
      BoxShadow(
        color: isDark
            ? const Color(0x66000000)
            : const Color(0x1A44546F),
        offset: const Offset(0, 5),
        blurRadius: 10,
      ),
    ];

    return ScaleTransition(
      scale: _animScale,
      child: GestureDetector(
        onTap: _onTap,
        child: Container(
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: borderColor),
            boxShadow: shadows,
          ),
          child: Center(
            child: widget.texto == 'camera'
                ? Stack(
                    children: [
                      Center(
                        child: Icon(
                          Icons.camera_alt_outlined,
                          size: 30,
                          color: textColor,
                        ),
                      ),
                      Positioned(
                        top: 5,
                        left: 5,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF111318),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'IA',
                            style: TextStyle(
                              color: Color(0xFFFFC107),
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : widget.texto == '⌫'
                    ? Icon(Icons.backspace_outlined, size: 23, color: textColor)
                    : Text(
                        widget.texto,
                        style: TextStyle(
                          fontSize: widget.texto.length > 2 ? 17 : 21,
                          fontWeight: isEquals ? FontWeight.w800 : FontWeight.w700,
                          color: textColor,
                          letterSpacing: 0,
                        ),
                      ),
          ),
        ),
      ),
    );
  }
}
