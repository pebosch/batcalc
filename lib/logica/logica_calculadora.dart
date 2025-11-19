class LogicaCalculadora {
  String _expresion = '';

  String get expresion => _expresion;

  void presionarBoton(String token) {
    if (token == 'CE') {
      _expresion = '';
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
      _cambiarSignoUltimoNumero();
      return;
    }

    _expresion += token;
  }

  void _evaluarExpresion() {
    if (_expresion.trim().isEmpty) return;

    try {
      final rpn = _toRPN(_expresion);
      final result = _evalRPN(rpn);

      if (result.isInfinite || result.isNaN) {
        _expresion = 'Error';
      } else {
        if (result % 1 == 0) {
          _expresion = result.toInt().toString();
        } else {
          _expresion = _formatDecimal(result, 10);
        }
      }
    } catch (e) {
      _expresion = 'Error';
    }
  }

  void _cambiarSignoUltimoNumero() {
    if (_expresion.isEmpty) return;

    int i = _expresion.length - 1;
    while (i >= 0 && _esParteNumero(_expresion[i])) {
      i--;
    }
    final start = i + 1;
    final ultimo = _expresion.substring(start);
    if (ultimo.isEmpty) return;

    if (start - 1 >= 0 && _expresion[start - 1] == '-') {
      final beforeMinusIndex = start - 2;
      if (beforeMinusIndex < 0 ||
          _esOperador(_expresion[beforeMinusIndex]) ||
          _expresion[beforeMinusIndex] == '(') {
        _expresion = _expresion.substring(0, start - 1) + ultimo;
        return;
      } else {}
    }

    if (start == 0) {
      _expresion = '-$_expresion';
    } else {
      final before = _expresion[start - 1];
      if (before == '(') {
        _expresion = '${_expresion.substring(0, start)}-$ultimo';
      } else if (_esOperador(before)) {
        _expresion = '${_expresion.substring(0, start)}-$ultimo';
      } else {
        _expresion = '${_expresion.substring(0, start)}(0-$ultimo)';
      }
    }
  }

  bool _esParteNumero(String ch) {
    return RegExp(r'[0-9.]').hasMatch(ch);
  }

  bool _esOperador(String ch) {
    return '+−-×*/÷%'.contains(ch);
  }

  List<String> _toRPN(String expr) {
    final tokens = <String>[];
    int i = 0;
    while (i < expr.length) {
      final ch = expr[i];

      if (ch == ' ') {
        i++;
        continue;
      }

      if (RegExp(r'[0-9.]').hasMatch(ch)) {
        int j = i + 1;
        while (j < expr.length && RegExp(r'[0-9.]').hasMatch(expr[j])) {
          j++;
        }
        tokens.add(expr.substring(i, j));
        i = j;
        continue;
      }

      if (ch == '×' || ch == '÷' || ch == '−' || ch == '%') {
        tokens.add(ch);
        i++;
        continue;
      }

      if (ch == '+' ||
          ch == '-' ||
          ch == '*' ||
          ch == '/' ||
          ch == '(' ||
          ch == ')') {
        tokens.add(ch);
        i++;
        continue;
      }

      tokens.add(ch);
      i++;
    }

    final output = <String>[];
    final ops = <String>[];

    int precedence(String op) {
      if (op == '+' || op == '-' || op == '−') return 1;
      if (op == '×' || op == '÷' || op == '*' || op == '/' || op == '%') {
        return 2;
      }
      return 0;
    }

    bool isLeftAssoc(String op) {
      return true;
    }

    for (var token in tokens) {
      if (RegExp(r'^[0-9]+(\.[0-9]+)?$').hasMatch(token)) {
        output.add(token);
      } else if (token == '(') {
        ops.add(token);
      } else if (token == ')') {
        while (ops.isNotEmpty && ops.last != '(') {
          output.add(ops.removeLast());
        }
        if (ops.isNotEmpty && ops.last == '(') {
          ops.removeLast();
        } else {
          throw Exception('Mismatched parentheses');
        }
      } else {
        String op = token;
        if (op == '−') op = '-';
        if (op == '×') op = '*';
        if (op == '÷') op = '/';

        while (ops.isNotEmpty && ops.last != '(') {
          String top = ops.last;
          String topNorm = top;
          if (topNorm == '−') topNorm = '-';
          if (topNorm == '×') topNorm = '*';
          if (topNorm == '÷') topNorm = '/';
          if ((isLeftAssoc(op) && precedence(topNorm) >= precedence(op)) ||
              (!isLeftAssoc(op) && precedence(topNorm) > precedence(op))) {
            output.add(ops.removeLast());
          } else {
            break;
          }
        }
        ops.add(op);
      }
    }

    while (ops.isNotEmpty) {
      final op = ops.removeLast();
      if (op == '(' || op == ')') throw Exception('Mismatched parentheses');
      output.add(op);
    }

    return output;
  }

  double _evalRPN(List<String> tokens) {
    final stack = <double>[];

    double parseNum(String s) {
      return double.parse(s);
    }

    for (var t in tokens) {
      String op = t;
      if (op == '−') op = '-';
      if (op == '×') op = '*';
      if (op == '÷') op = '/';

      if (RegExp(r'^[0-9]+(\.[0-9]+)?$').hasMatch(op)) {
        stack.add(parseNum(op));
      } else if ('+-*/%'.contains(op)) {
        if (stack.length < 2) throw Exception('Invalid expression');
        final b = stack.removeLast();
        final a = stack.removeLast();
        double res;
        switch (op) {
          case '+':
            res = a + b;
            break;
          case '-':
            res = a - b;
            break;
          case '*':
            res = a * b;
            break;
          case '/':
            if (b == 0) throw Exception('Division by zero');
            res = a / b;
            break;
          case '%':
            if (b == 0) throw Exception('Modulo by zero');
            res = a % b;
            break;
          default:
            throw Exception('Operador desconocido');
        }
        stack.add(res);
      } else {
        throw Exception('Token desconocido $t');
      }
    }

    if (stack.length != 1) throw Exception('Expresión inválida');
    return stack.single;
  }

  String _formatDecimal(double val, int maxDecimals) {
    String s = val.toStringAsFixed(maxDecimals);

    s = s.replaceFirst(RegExp(r'\.?0+$'), '');
    return s;
  }
}
