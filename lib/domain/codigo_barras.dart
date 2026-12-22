/// Generación y validación de códigos de barras internos.
///
/// Formato: EAN-13 con prefijo 200 (rango GS1 200-299 reservado para uso
/// interno) + 9 dígitos de secuencia + 1 dígito de control.
library;

class CodigoBarras {
  /// Prefijo interno fijo. Rango GS1 200-299 para uso interno.
  static const String prefijo = '200';

  /// Construye un EAN-13 válido a partir de una secuencia (>= 1).
  ///
  /// Ejemplo: secuencia 1 -> '2000000000015'
  static String construirEAN13(int secuencia) {
    if (secuencia < 1) {
      throw ArgumentError.value(secuencia, 'secuencia', 'Debe ser >= 1');
    }
    if (secuencia > 999999999) {
      throw ArgumentError.value(secuencia, 'secuencia', 'Excede 9 dígitos');
    }
    final datos = secuencia.toString().padLeft(9, '0');
    final base = '$prefijo$datos'; // 12 dígitos
    final control = _digitoControl(base);
    return '$base$control';
  }

  /// Calcula el dígito de control EAN-13 de una base de 12 dígitos.
  ///
  /// Algoritmo estándar: posiciones pares (0-indexed) x1, impares x3.
  static String _digitoControl(String doce) {
    assert(doce.length == 12);
    int suma = 0;
    for (int i = 0; i < 12; i++) {
      final d = int.parse(doce[i]);
      suma += (i.isEven) ? d : d * 3;
    }
    final control = (10 - (suma % 10)) % 10;
    return control.toString();
  }

  /// Valida que una cadena sea un EAN-13 con dígito de control correcto.
  static bool esEAN13Valido(String codigo) {
    if (codigo.length != 13) return false;
    if (!RegExp(r'^\d{13}$').hasMatch(codigo)) return false;
    final base = codigo.substring(0, 12);
    final controlEsperado = _digitoControl(base);
    return codigo[12] == controlEsperado;
  }

  /// `true` si el código es un código interno generado por Mi Caja.
  static bool esCodigoInterno(String codigo) {
    return codigo.length == 13 && codigo.startsWith(prefijo);
  }
}