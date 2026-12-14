import 'dart:math';

class LogicaCalculadora {
  String _ultimaOperacionMostrada = '';
  String _expresion = '';
  String _ultimoResultado = '0';

  String get expresion => _expresion;
  String get ultimaOperacion => _ultimaOperacionMostrada;
  String get ultimoResultado => _ultimoResultado;

  void presionarBoton(String token) {
    if (token == 'CE') {
      _borrarUltimoOperando();
      return;
    }

    if (token == 'C') {
      _expresion = '';
      _ultimaOperacionMostrada = '';
      _ultimoResultado = '0';
      return;
    }

    if (token == '⌫') {
      if (_expresion.isNotEmpty) {
        _expresion = _expresion.substring(0, _expresion.length - 1);
      }
      return;
    }

    if (token == '=') {
      _evaluarExpresion();
      return;
    }

    if (token == '+/−') {
      _toggleSigno();
      return;
    }

    if (token == '√') {
      _expresion += 'sqrt:';
      return;
    }

    if (token == 'x²') {
      _expresion += ':pow2';
      return;
    }

    if (token == '1/x') {
      _calcularReciproco();
      return;
    }

    if (token == 'Ans') {
      _expresion += _ultimoResultado;
      return;
    }

    if (token == 'CAM') {
      return;
    }

    _expresion += token;
  }

  void _borrarUltimoOperando() {
    if (_expresion.isEmpty) return;

    int ultimoOperador = -1;

    for (int i = _expresion.length - 1; i >= 0; i--) {
      final caracter = _expresion[i];

      if (caracter == '×' || caracter == '÷' || caracter == '+') {
        ultimoOperador = i;
        break;
      }

      if (caracter == '−' || caracter == '-') {
        final esUnario = i == 0 ||
            '+−×÷*-'.contains(_expresion[i - 1]);
        if (!esUnario) {
          ultimoOperador = i;
          break;
        }
      }
    }

    if (ultimoOperador >= 0) {
      _expresion = _expresion.substring(0, ultimoOperador + 1);
    } else {
      _expresion = '';
    }
  }

  void _evaluarExpresion() {
    if (_expresion.trim().isEmpty || _expresion == '0') {
      _expresion = '0';
      _ultimaOperacionMostrada = '';
      return;
    }

    try {
      String expr = _expresion;

      expr = expr
          .replaceAll('×', '*')
          .replaceAll('÷', '/')
          .replaceAll('−', '-')
          .replaceAll(' ', '');

      expr = _resolverEspeciales(expr);

      final resultado = _evaluarSimple(expr);

      _ultimoResultado = _formatear(resultado);

      _ultimaOperacionMostrada = formatearParaPantalla(_expresion);

      _expresion = _ultimoResultado;
    } catch (_) {
      _expresion = '0';
    }
  }

  String _resolverEspeciales(String expr) {
    while (expr.contains('sqrt:')) {
      final match = RegExp(r'sqrt:(-?\d+\.?\d*)').firstMatch(expr);
      if (match == null) break;

      final valor = double.parse(match.group(1)!);
      final resultado = sqrt(valor);

      expr = expr.replaceFirst(match.group(0)!, resultado.toString());
    }

    while (expr.contains(':pow2')) {
      final match = RegExp(r'(-?\d+\.?\d*):pow2').firstMatch(expr);
      if (match == null) break;

      final valor = double.parse(match.group(1)!);
      final resultado = valor * valor;

      expr = expr.replaceFirst(match.group(0)!, resultado.toString());
    }

    return expr;
  }

  double _evaluarSimple(String expr) {
    final tokens = <String>[];
    final buffer = StringBuffer();

    for (int i = 0; i < expr.length; i++) {
      final c = expr[i];

      if (c == '-' && (i == 0 || '+-*/%'.contains(expr[i - 1]))) {
        buffer.write(c);
        continue;
      }

      if ('+-*/%'.contains(c)) {
        if (buffer.isNotEmpty) {
          tokens.add(buffer.toString());
          buffer.clear();
        }
        tokens.add(c);
        continue;
      }

      buffer.write(c);
    }

    if (buffer.isNotEmpty) {
      tokens.add(buffer.toString());
    }

    double result = double.parse(tokens[0]);

    for (int i = 1; i < tokens.length; i += 2) {
      final op = tokens[i];
      final num = double.parse(tokens[i + 1]);

      switch (op) {
        case '+':
          result += num;
          break;
        case '-':
          result -= num;
          break;
        case '*':
          result *= num;
          break;
        case '/':
          result /= num;
          break;
        case '%':
          result %= num;
          break;
      }
    }

    return result;
  }

  void _calcularReciproco() {
    if (_expresion.isEmpty) return;

    final regex = RegExp(r'(-?\d+\.?\d*)$');
    final match = regex.firstMatch(_expresion);
    if (match == null) return;

    final numero = double.tryParse(match.group(0)!);
    if (numero == null || numero == 0) return;

    final reciprocal = _formatear(1 / numero);
    _expresion = _expresion.substring(0, match.start) + reciprocal;
  }

  void _toggleSigno() {
    if (_expresion.isEmpty) return;

    final regex = RegExp(r'(-?\d+\.?\d*)$');
    final match = regex.firstMatch(_expresion);

    if (match == null) return;

    final numero = match.group(0)!;
    final start = match.start;

    if (numero.startsWith('-')) {
      _expresion = '${_expresion.substring(0, start)}${numero.substring(1)}';
    } else {
      _expresion = '${_expresion.substring(0, start)}-$numero';
    }
  }

  void setOperacionCompleta(String operacion, String resultado) {
    _ultimaOperacionMostrada = operacion;
    _expresion = resultado;
  }

  String formatearParaPantalla(String expr) {
    return expr
        .replaceAll('sqrt:', '√')
        .replaceAll(':pow2', '²')
        .replaceAll('*', '×')
        .replaceAll('/', '÷')
        .replaceAll('-', '−');
  }

  String _formatear(double v) {
    return v.toStringAsFixed(10).replaceFirst(RegExp(r'\.?0+$'), '');
  }
}
