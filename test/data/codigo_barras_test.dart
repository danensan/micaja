import 'package:flutter_test/flutter_test.dart';
import 'package:micaja/domain/codigo_barras.dart';

void main() {
  group('CodigoBarras', () {
    test('construirEAN13 produce un código de 13 dígitos con prefijo 200', () {
      final codigo = CodigoBarras.construirEAN13(1);
      expect(codigo.length, 13);
      expect(codigo.startsWith('200'), isTrue);
    });

    test('construirEAN13 produce códigos únicos para secuencias distintas', () {
      final a = CodigoBarras.construirEAN13(1);
      final b = CodigoBarras.construirEAN13(2);
      final c = CodigoBarras.construirEAN13(999999999);
      expect({a, b, c}.length, 3);
    });

    test('construirEAN13 con secuencia 0 o negativa lanza ArgumentError', () {
      expect(() => CodigoBarras.construirEAN13(0), throwsArgumentError);
      expect(() => CodigoBarras.construirEAN13(-5), throwsArgumentError);
    });

    test('el dígito de control es correcto según el algoritmo estándar', () {
      // Código conocido de ejemplo: 200000000001 -> control 5
      expect(CodigoBarras.construirEAN13(1), '2000000000015');
      // Verificación con un EAN-13 comercial conocido: 4006381333931
      expect(CodigoBarras.esEAN13Valido('4006381333931'), isTrue);
    });

    test('esEAN13Valido rechaza longitudes incorrectas y no numéricos', () {
      expect(CodigoBarras.esEAN13Valido('123'), isFalse);
      expect(CodigoBarras.esEAN13Valido('200000000001X'), isFalse);
      expect(CodigoBarras.esEAN13Valido('2000000000015'), isTrue);
    });

    test('esEAN13Valido rechaza dígito de control incorrecto', () {
      expect(CodigoBarras.esEAN13Valido('2000000000016'), isFalse);
    });

    test('esCodigoInterno detecta prefijo 200', () {
      expect(CodigoBarras.esCodigoInterno(CodigoBarras.construirEAN13(1)), isTrue);
      expect(CodigoBarras.esCodigoInterno('4006381333931'), isFalse);
    });
  });
}