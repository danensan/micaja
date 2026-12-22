import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import '../domain/codigo_barras.dart';

part 'app_database.g.dart';

// ---------------------------------------------------------------------------
// Tablas
// ---------------------------------------------------------------------------

class Productos extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get codigoBarras => text().unique()();
  TextColumn get nombre => text()();
  RealColumn get precioVenta => real()();
  RealColumn get precioCosto => real().nullable()();
  IntColumn get stockActual => integer().withDefault(const Constant(0))();
  IntColumn get stockMinimo => integer().withDefault(const Constant(0))();
  TextColumn get categoria => text().nullable()();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

class Ventas extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get fecha => dateTime().withDefault(currentDateAndTime)();
  RealColumn get total => real()();
  TextColumn get metodoPago => text()(); // efectivo | tarjeta | transferencia
  TextColumn get estado => text().withDefault(const Constant('completada'))();
  // completada | anulada
  TextColumn get operador => text().nullable()();
  TextColumn get nota => text().nullable()();
  TextColumn get motivoAnulacion => text().nullable()();
  DateTimeColumn get anuladaAt => dateTime().nullable()();
}

class VentaItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get ventaId => integer().references(Ventas, #id)();
  IntColumn get productoId => integer().references(Productos, #id)();
  IntColumn get cantidad => integer()();
  RealColumn get precioUnitario => real()();
  RealColumn get subtotal => real()();
}

class Movimientos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get productoId => integer().references(Productos, #id)();
  TextColumn get tipo =>
      text()(); // entrada | salida | ajuste | venta | anulacion
  IntColumn get cantidad => integer()(); // positiva o negativa segun tipo
  TextColumn get nota => text().nullable()();
  TextColumn get operador => text().nullable()();
  IntColumn get ventaId => integer().nullable()();
  DateTimeColumn get fecha => dateTime().withDefault(currentDateAndTime)();
}

class Configuracion extends Table {
  TextColumn get clave => text()();
  TextColumn get valor => text()();

  @override
  Set<Column> get primaryKey => {clave};
}

class Operadores extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text()();
  TextColumn get pinHash => text().nullable()();
  TextColumn get rol => text().withDefault(const Constant('dependienta'))();
  // admin | dependienta
  BoolColumn get activo => boolean().withDefault(const Constant(true))();
  TextColumn get dispositivoUuid => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// ---------------------------------------------------------------------------
// Base de datos
// ---------------------------------------------------------------------------

@DriftDatabase(
  tables: [
    Productos,
    Ventas,
    VentaItems,
    Movimientos,
    Configuracion,
    Operadores,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'micaja');
  }

  Stream<List<Producto>> watchProductos() {
    return (select(
      productos,
    )..orderBy([(t) => OrderingTerm.asc(t.nombre)])).watch();
  }

  AppDatabase.test(super.e);

  
  Future<List<Producto>> obtenerProductos({bool soloActivos = true}) {
  final query = select(productos);
  if (soloActivos) {
    query.where((t) => t.activo.equals(true));
  }
  query.orderBy([(t) => OrderingTerm.asc(t.nombre)]);
  return query.get();
}

Future<Producto?> obtenerProductoPorId(int id) {
  return (select(productos)..where((t) => t.id.equals(id))).getSingleOrNull();
}

Future<Producto?> buscarPorCodigo(String codigo) {
  return (select(productos)..where((t) => t.codigoBarras.equals(codigo)))
      .getSingleOrNull();
}

// --- Productos: escritura ---

Future<int> insertarProducto(ProductosCompanion p) {
  return into(productos).insert(p);
}

/// Actualiza un producto existente. Devuelve `true` si se modificó una fila.
Future<bool> actualizarProducto(ProductosCompanion p) async {
  // Requiere que `p.id` esté presente.
  final rows = await update(productos).replace(p);
  return rows;
}

// --- Códigos internos ---

/// Genera un EAN-13 interno único y lo reserva en `Configuracion`.
///
/// La reserva incrementa el contador `secuenciaCodigoInterno` de forma
/// atómica. Si el código generado colisionara con uno existente (por
/// ejemplo, tras una sincronización), reintenta con la siguiente secuencia.
Future<String> generarCodigoBarrasInterno() async {
  return transaction(() async {
    const clave = 'secuenciaCodigoInterno';
    final fila = await (select(configuracion)
          ..where((t) => t.clave.equals(clave)))
        .getSingleOrNull();

    int secuencia = int.tryParse(fila?.valor ?? '0') ?? 0;

    // Reintento por si el código ya existe (colisión tras sync).
    for (int intento = 0; intento < 100; intento++) {
      secuencia += 1;
      final codigo = CodigoBarras.construirEAN13(secuencia);
      final existente = await buscarPorCodigo(codigo);
      if (existente == null) {
        // Reservar la secuencia
        if (fila == null) {
          await into(configuracion)
              .insert(ConfiguracionCompanion.insert(clave: clave, valor: '$secuencia'));
        } else {
          await (update(configuracion)..where((t) => t.clave.equals(clave)))
              .write(ConfiguracionCompanion(valor: Value('$secuencia')));
        }
        return codigo;
      }
    }
    throw StateError('No se pudo generar un código interno único');
  });
}
}
