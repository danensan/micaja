import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:micaja/data/app_database.dart';
import 'package:drift/drift.dart' show Value;

void main() {
  test('base de datos en memoria: insertar y leer un producto', () async {
    final db = AppDatabase.test(NativeDatabase.memory());
    addTearDown(db.close);

    final id = await db.insertarProducto(
      ProductosCompanion.insert(
        codigoBarras: '2000000000017',
        nombre: 'Arroz popular 1kg',
        precioVenta: 1250.0,
        stockActual: const Value(10),
        stockMinimo: const Value(3),
      ),
    );

    expect(id, greaterThan(0));

    final encontrado = await db.buscarPorCodigo('2000000000017');
    expect(encontrado, isNotNull);
    expect(encontrado!.nombre, 'Arroz popular 1kg');
    expect(encontrado.stockActual, 10);
  });
}