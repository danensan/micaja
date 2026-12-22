import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:micaja/data/app_database.dart';
import 'package:micaja/domain/codigo_barras.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.test(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  test('insertar y buscar producto por código (2.8)', () async {
    final id = await db.insertarProducto(
      ProductosCompanion.insert(
        codigoBarras: '2000000000015',
        nombre: 'Arroz popular 1kg',
        precioVenta: 1250.0,
        stockActual: const Value(10),
        stockMinimo: const Value(3),
      ),
    );
    expect(id, greaterThan(0));

    final p = await db.buscarPorCodigo('2000000000015');
    expect(p, isNotNull);
    expect(p!.nombre, 'Arroz popular 1kg');
    expect(p.stockActual, 10);
  });

  test('buscarPorCodigo devuelve null si no existe', () async {
    final p = await db.buscarPorCodigo('9999999999999');
    expect(p, isNull);
  });

  test('actualizarProducto modifica campos (2.1)', () async {
    final id = await db.insertarProducto(
      ProductosCompanion.insert(
        codigoBarras: '2000000000015',
        nombre: 'Arroz popular 1kg',
        precioVenta: 1250.0,
      ),
    );
    final original = await db.obtenerProductoPorId(id);
    expect(original!.precioVenta, 1250.0);

    final actualizado = original.copyWith(precioVenta: 1300.0, nombre: 'Arroz 1kg');
    final ok = await db.actualizarProducto(actualizado.toCompanion(true));
    expect(ok, isTrue);

    final releido = await db.obtenerProductoPorId(id);
    expect(releido!.precioVenta, 1300.0);
    expect(releido.nombre, 'Arroz 1kg');
  });

  test('obtenerProductos devuelve solo activos por defecto', () async {
    await db.insertarProducto(
      ProductosCompanion.insert(
        codigoBarras: '2000000000015',
        nombre: 'Activo',
        precioVenta: 100.0,
      ),
    );
    await db.insertarProducto(
      ProductosCompanion.insert(
        codigoBarras: '2000000000022',
        nombre: 'Inactivo',
        precioVenta: 100.0,
        activo: const Value(false),
      ),
    );
    final activos = await db.obtenerProductos();
    expect(activos.length, 1);
    expect(activos.first.nombre, 'Activo');

    final todos = await db.obtenerProductos(soloActivos: false);
    expect(todos.length, 2);
  });

  test('generarCodigoBarrasInterno produce EAN-13 válido y único (2.11)', () async {
    final c1 = await db.generarCodigoBarrasInterno();
    final c2 = await db.generarCodigoBarrasInterno();
    final c3 = await db.generarCodigoBarrasInterno();

    expect(CodigoBarras.esEAN13Valido(c1), isTrue);
    expect(CodigoBarras.esEAN13Valido(c2), isTrue);
    expect(CodigoBarras.esEAN13Valido(c3), isTrue);
    expect({c1, c2, c3}.length, 3);
    expect(CodigoBarras.esCodigoInterno(c1), isTrue);
  });

  test('el código generado se puede guardar y luego buscar (2.11)', () async {
    final codigo = await db.generarCodigoBarrasInterno();
    await db.insertarProducto(
      ProductosCompanion.insert(
        codigoBarras: codigo,
        nombre: 'Producto sin código comercial',
        precioVenta: 500.0,
      ),
    );

    final encontrado = await db.buscarPorCodigo(codigo);
    expect(encontrado, isNotNull);
    expect(encontrado!.nombre, 'Producto sin código comercial');
  });

  test('el contador de secuencia persiste y sigue incrementando', () async {
    final c1 = await db.generarCodigoBarrasInterno();
    expect(c1, CodigoBarras.construirEAN13(1));
    final c2 = await db.generarCodigoBarrasInterno();
    expect(c2, CodigoBarras.construirEAN13(2));
  });
}