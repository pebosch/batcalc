import 'dart:io';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:math_expressions/math_expressions.dart';

class IAService {
  final TextRecognizer _textRecognizer = TextRecognizer();

  Future<String> reconocerTexto(String imagePath) async {
    final inputImage = InputImage.fromFile(File(imagePath));

    try {
      final result = await _textRecognizer.processImage(inputImage);
      return result.text;
    } catch (e) {
      return '';
    }
  }

  String resolverOperacion(String texto) {
    texto = _limpiarTexto(texto);

    try {
      final parser = GrammarParser();
      final expression = parser.parse(texto);

      final contextModel = ContextModel();
      final evaluator = RealEvaluator(contextModel);

      final result = evaluator.evaluate(expression);

      return result.toString();
    } catch (e) {
      return 'Error';
    }
  }

  String _limpiarTexto(String texto) {
    return texto
        .replaceAll(' ', '')
        .replaceAll('\n', '')
        .replaceAll('x', '*')
        .replaceAll('X', '*')
        .replaceAll('÷', '/')
        .replaceAll('O', '0')
        .replaceAll('l', '1')
        .replaceAll(',', '.')
        .replaceAll(RegExp(r'[^0-9+\-*/().]'), '');
  }

  void dispose() {
    _textRecognizer.close();
  }
}
