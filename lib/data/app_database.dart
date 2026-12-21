import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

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



  Future<int> insertarProducto(ProductosCompanion p) =>
      into(productos).insert(p);

  Future<Producto?> buscarPorCodigo(String codigo) => (select(
    productos,
  )..where((t) => t.codigoBarras.equals(codigo))).getSingleOrNull();
}
