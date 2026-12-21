# Prompt pendiente para Google Stitch

> Estado: pendiente de aplicar cuando retomemos el diseño.
> Motivo: priorizamos avanzar el código y completamos el diseño en paralelo.
> Ver `docs/design/` para el export actual (20 frames, base visual).

## Contexto

El export actual en `docs/design/` (proyecto Stitch) tiene 20 frames con
el sistema de diseño bien resuelto, pero NO refleja el modelo "1
dispositivo = 1 operador" ni varios P0. Hay que aplicar el delta de
corrección de abajo antes de la Fase 14 (pulido UI).

## Delta de corrección (pegar en Stitch)

Ver bloque completo en este archivo. Se aplicará en una sesión dedicada
a Stitch después de cerrar Fase 1 (base) o antes de Fase 14 (pulido UI).

## Hallazgos pendientes de corregir en Stitch

Bloqueantes:
1. Renombrar "Inventario Mipime" -> "Mi Caja" en todo el proyecto.
2. Modelo 1 dispositivo = 1 operador (7 frames del ajuste).
3. Botón "Generar código" en formulario de producto (RF-14b).
4. Pantalla de Licencia (RF-86).
5. Banners: solo lectura, licencia por vencer, respaldo pendiente.
6. Exportar código de barras (RF-14c) + lote de etiquetas (RF-14d).
7. Reportes faltantes: más vendidos, inventario, por operador.

Importantes:
- Estados de carga y error.
- Confirmación de anulación con motivo.
- "Este dispositivo" reemplaza "Operador actual" en Ajustes.
- Eliminar "Operador en turno" de Datos del negocio.
- Gestión de productos inactivos y "Acerca de" como pantallas.
- Renombrar carpeta docs/desing -> docs/design.

Cosméticos:
- Eliminar botones "Ver vacío" del prototipo (no van a la app real).
- Registrar paleta azul (#2563EB) como decisión en estado_actual.md.
