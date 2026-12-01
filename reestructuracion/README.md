# Scripts de Reestructuración de la Base de Datos (Oracle 21c XE)

Esta carpeta contiene **exclusivamente scripts auxiliares de mantenimiento y reestructuración** para el proyecto **Sistemas de Bases de Datos (SBD1) — Grupo 7**. Su propósito es facilitar el vaciado de datos o el reinicio completo de la estructura física antes de volver a ejecutar [`scripts/01_ddl_estructura.sql`](../scripts/01_ddl_estructura.sql) y [`scripts/02_dml_inserts.sql`](../scripts/02_dml_inserts.sql).

> **Advertencia:** Los scripts de esta carpeta eliminan registros u objetos de la base de datos de forma permanente. **No ejecute un archivo completo de una sola vez**; abra el script en DataGrip y ejecute únicamente la sección o línea individual que necesite.

## Contenido

| Archivo | Propósito | Secciones incluidas |
| :--- | :--- | :--- |
| [`01_eliminar_registros.sql`](./01_eliminar_registros.sql) | Eliminar registros de las 23 tablas del proyecto sin borrar la estructura. | 1. Eliminación individual (`delete from` en orden hijas → padres)<br>2. Eliminación en cascada (bloque PL/SQL total con `truncate`, bloque PL/SQL por tabla padre y referencia `truncate ... cascade`)<br>3. Reinicio de secuencias a `1` |
| [`02_eliminar_tablas.sql`](./02_eliminar_tablas.sql) | Eliminar las 23 tablas (y opcionalmente vistas y secuencias) para reconstruir el esquema desde cero. | 1. Eliminación individual (`drop table` en orden hijas → padres)<br>2. Eliminación en cascada (`drop table ... cascade constraints` línea por línea + `purge recyclebin`)<br>3. Eliminación individual de vistas y secuencias |

## Notas técnicas para Oracle Database 21c XE

1. **`TRUNCATE TABLE ... CASCADE` vs. `ON DELETE CASCADE`:** En Oracle 21c XE, la cláusula `truncate table <TABLA> cascade` solo se ejecuta si todas las claves foráneas hijas fueron creadas con `on delete cascade`. Como el DDL del proyecto no utiliza `on delete cascade`, en [`01_eliminar_registros.sql`](./01_eliminar_registros.sql) se incluyen bloques PL/SQL listos para ejecutar que realizan el borrado en cascada de forma segura (sin provocar `ORA-02266` ni `ORA-14705`).
2. **Reinicio de secuencias:** Tras vaciar registros con `01_eliminar_registros.sql`, ejecute la **Sección 3** para reiniciar las secuencias a `1` antes de volver a correr `scripts/02_dml_inserts.sql`.
3. **Secuencias al recrear el DDL:** Si elimina las tablas con `02_eliminar_tablas.sql` para volver a ejecutar `scripts/01_ddl_estructura.sql`, recuerde ejecutar también las sentencias `drop sequence` de la **Sección 3**, ya que `create sequence` en Oracle no admite `or replace`.
