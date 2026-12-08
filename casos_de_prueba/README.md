# Casos de Prueba — Proyecto de Base de Datos (Grupo 7)

Carpeta destinada al registro, documentación y ejecución de los **casos de prueba** sobre la base de datos transaccional del caso de estudio **Viajes y Turismo** en **Oracle Database 21c Express Edition (XE)** mediante **JetBrains DataGrip**.

## Estructura de Scripts de Prueba

- [`01_casos_de_prueba_ddl_dml.sql`](./01_casos_de_prueba_ddl_dml.sql): Pruebas de integridad estructural (PK, FK, `CHECK`, `UNIQUE`), verificación de carga mínima de 10 registros reales por tabla de entrada (`RI-05`) y pruebas negativas de inserción/actualización (23 positivos + 93 negativos con `ROLLBACK`).
- [`02_casos_de_prueba_plsql_seguridad.sql`](./02_casos_de_prueba_plsql_seguridad.sql): Lote de carga integral de datos invocando los procedimientos almacenados de negocio.
- [`03_casos_de_prueba_plsql_programas.sql`](./03_casos_de_prueba_plsql_programas.sql): Suite independiente de **48 casos de prueba** (6 por objeto: positivos, negativos y de borde con `ROLLBACK` y errores puros del catálogo Oracle `ORA-20001..ORA-20011`, `ORA-00001`, `ORA-02290`, `ORA-02291`, sin `DBMS_OUTPUT`) para los 6 procedimientos almacenados (`sp_ri11_registrar_itinerario`, `sp_ri13_val_contrato_agencia`, `sp_registrar_paquete_contrato`, `sp_ri17_registrar_pasajero`, `sp_ri09_registrar_precio`, `sp_ri01_val_salida_contrato`), las 2 funciones (`fn_calcular_edad_viajero`, `fn_ri02_convertir_usd_eur`) y la verificación arquitectónica de 0 triggers DML.

## Convención de Registro

Cada caso de prueba debe documentarse indicando:
1. **ID del Caso de Prueba** (ej. `CP-01`).
2. **Objetivo / Regla de Integridad evaluada** (`RI-01`..`RI-05`, DDL, DML o Seguridad Lógica).
3. **Sentencia SQL / Bloque PL/SQL de prueba**.
4. **Resultado esperado** (éxito con `COMMIT` o rechazo controlado con código `ORA-xxxxx` / `ROLLBACK`).
