-- =============================================================================
-- PROYECTO DE BASE DE DATOS (SBD1) - GRUPO 7
-- REESTRUCTURACIÓN 01: ELIMINACIÓN DE REGISTROS (DML / TRUNCATE)
-- Motor: Oracle Database 21c Express Edition (XE)
-- Propósito: Script auxiliar exclusivamente para vaciar datos durante pruebas
--            y reestructuración de la base de datos (23 tablas del proyecto).
--
-- ADVERTENCIA: NO ejecutar este archivo completo de una sola vez.
--              Seleccione y ejecute únicamente la sección o línea individual
--              que necesite (Sección 1 o Sección 2, y opcionalmente Sección 3).
-- =============================================================================


-- =============================================================================
-- SECCIÓN 1: ELIMINACIÓN INDIVIDUAL DE REGISTROS (UNA LÍNEA POR TABLA)
-- =============================================================================
-- Ordenadas estrictamente de tablas hijas a tablas padres (Nivel 3 -> Nivel 0)
-- para respetar las claves foráneas (FK).
-- Puede ejecutar una sola línea (si la tabla no tiene hijas con datos) o
-- seleccionar todas las líneas de esta sección junto con COMMIT para vaciar
-- toda la base de datos.
-- =============================================================================

-- Nivel 3: Tablas hoja (dependen de Nivel 2, Nivel 1 y/o Nivel 0)
delete from DET_PASAJEROS;
delete from VALORACION_VIAJES;

-- Nivel 2: Tablas intermedias (dependen de Nivel 1 y/o Nivel 0)
delete from ESPECIALIZACION_DETALLE;
delete from CALENDARIO_ANUAL;
delete from HIST_PRECIOS;
delete from DET_SERVICIOS;
delete from ITINERARIOS;
delete from PAQUETE_CONTRATOS;

-- Nivel 1: Tablas dependientes de Nivel 0
delete from SOCIOS_NEGOCIO;
delete from AGENCIAS_PROVEEDORES;
delete from AGENCIAS_ASESORES;
delete from PAQUETE_TURISTICO;
delete from CIUDADES;
delete from PASAPORTES;
delete from REG_AGENCIAS;
delete from REG_PASAJEROS;

-- Nivel 0: Tablas raíz / maestras (sin claves foráneas salientes)
delete from AGENCIAS_VIAJES;
delete from PROVEEDORES;
delete from ASESOR_VIAJES;
delete from AREAS_INTERES;
delete from PAISES;
delete from CLIENTES;
delete from VIAJEROS;

-- Confirmar (o usar ROLLBACK; para deshacer antes del COMMIT)
commit;
-- rollback;


-- =============================================================================
-- SECCIÓN 2: ELIMINACIÓN EN CASCADA DE REGISTROS
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 2.1. ELIMINACIÓN EN CASCADA TOTAL DE LA BASE DE DATOS (RECOMENDADO)
-- -----------------------------------------------------------------------------
-- Deshabilita temporalmente las FKs de las 23 tablas del proyecto, vacía todas
-- las tablas con TRUNCATE TABLE y vuelve a habilitar las FKs.
-- Funciona directamente con 01_ddl_estructura.sql aunque las FKs no tengan
-- ON DELETE CASCADE (evita ORA-02266 y ORA-14705) y no afecta otras tablas
-- ajenas al proyecto que existan en el esquema.
-- -----------------------------------------------------------------------------
begin
  -- Paso 1: Deshabilitar las claves foráneas activas de las tablas del proyecto
  for fk in (
    select table_name, constraint_name
      from user_constraints
     where constraint_type = 'R'
       and status = 'ENABLED'
       and table_name in (
         'DET_PASAJEROS', 'VALORACION_VIAJES',
         'ESPECIALIZACION_DETALLE', 'CALENDARIO_ANUAL', 'HIST_PRECIOS',
         'DET_SERVICIOS', 'ITINERARIOS', 'PAQUETE_CONTRATOS',
         'SOCIOS_NEGOCIO', 'AGENCIAS_PROVEEDORES', 'AGENCIAS_ASESORES',
         'PAQUETE_TURISTICO', 'CIUDADES', 'PASAPORTES',
         'REG_AGENCIAS', 'REG_PASAJEROS',
         'AGENCIAS_VIAJES', 'PROVEEDORES', 'ASESOR_VIAJES',
         'AREAS_INTERES', 'PAISES', 'CLIENTES', 'VIAJEROS'
       )
  ) loop
    execute immediate 'alter table ' || fk.table_name || ' disable constraint ' || fk.constraint_name;
  end loop;

  -- Paso 2: Truncar todas las tablas existentes del proyecto
  for t in (
    select table_name
      from user_tables
     where table_name in (
       'DET_PASAJEROS', 'VALORACION_VIAJES',
       'ESPECIALIZACION_DETALLE', 'CALENDARIO_ANUAL', 'HIST_PRECIOS',
       'DET_SERVICIOS', 'ITINERARIOS', 'PAQUETE_CONTRATOS',
       'SOCIOS_NEGOCIO', 'AGENCIAS_PROVEEDORES', 'AGENCIAS_ASESORES',
       'PAQUETE_TURISTICO', 'CIUDADES', 'PASAPORTES',
       'REG_AGENCIAS', 'REG_PASAJEROS',
       'AGENCIAS_VIAJES', 'PROVEEDORES', 'ASESOR_VIAJES',
       'AREAS_INTERES', 'PAISES', 'CLIENTES', 'VIAJEROS'
     )
  ) loop
    execute immediate 'truncate table ' || t.table_name;
  end loop;

  -- Paso 3: Rehabilitar las claves foráneas de las tablas del proyecto
  for fk in (
    select table_name, constraint_name
      from user_constraints
     where constraint_type = 'R'
       and status = 'DISABLED'
       and table_name in (
         'DET_PASAJEROS', 'VALORACION_VIAJES',
         'ESPECIALIZACION_DETALLE', 'CALENDARIO_ANUAL', 'HIST_PRECIOS',
         'DET_SERVICIOS', 'ITINERARIOS', 'PAQUETE_CONTRATOS',
         'SOCIOS_NEGOCIO', 'AGENCIAS_PROVEEDORES', 'AGENCIAS_ASESORES',
         'PAQUETE_TURISTICO', 'CIUDADES', 'PASAPORTES',
         'REG_AGENCIAS', 'REG_PASAJEROS',
         'AGENCIAS_VIAJES', 'PROVEEDORES', 'ASESOR_VIAJES',
         'AREAS_INTERES', 'PAISES', 'CLIENTES', 'VIAJEROS'
       )
  ) loop
    execute immediate 'alter table ' || fk.table_name || ' enable constraint ' || fk.constraint_name;
  end loop;
end;
/


-- -----------------------------------------------------------------------------
-- 2.2. ELIMINACIÓN EN CASCADA DESDE UNA TABLA PADRE ESPECÍFICA (PL/SQL)
-- -----------------------------------------------------------------------------
-- Cambie el valor de v_tabla_raiz por la tabla que desea vaciar (por ejemplo:
-- 'PAQUETE_TURISTICO', 'AGENCIAS_VIAJES', 'PAISES', 'VIAJEROS', etc.).
-- El bloque detecta automáticamente todas las tablas hijas/nietas mediante
-- USER_CONSTRAINTS y borra los registros de abajo hacia arriba en cascada.
-- -----------------------------------------------------------------------------
declare
  v_tabla_raiz varchar2(50) := 'PAQUETE_TURISTICO';
begin
  for r in (
    with deps as (
      select distinct fk.table_name as tabla_hija,
                      pk.table_name as tabla_padre
        from user_constraints fk
        join user_constraints pk
          on fk.r_constraint_name = pk.constraint_name
       where fk.constraint_type = 'R'
    ),
    hijas as (
      select tabla_hija as tabla, level + 1 as nivel
        from deps
       start with tabla_padre = upper(v_tabla_raiz)
      connect by nocycle prior tabla_hija = tabla_padre
    ),
    arbol as (
      select upper(v_tabla_raiz) as tabla, 1 as nivel from dual
      union all
      select tabla, nivel from hijas
    )
    select a.tabla
      from arbol a
      join user_tables ut
        on ut.table_name = a.tabla
     group by a.tabla
     order by max(a.nivel) desc
  ) loop
    execute immediate 'delete from ' || r.tabla;
  end loop;

  commit;
end;
/


-- -----------------------------------------------------------------------------
-- 2.3. LÍNEAS INDIVIDUALES TRUNCATE TABLE ... CASCADE (REFERENCIA ORACLE 21c)
-- -----------------------------------------------------------------------------
-- NOTA TÉCNICA DE ORACLE 21c XE:
-- Las sentencias TRUNCATE TABLE <TABLA> CASCADE solo funcionan en Oracle cuando
-- todas las claves foráneas hijas fueron creadas con ON DELETE CASCADE.
-- En el DDL actual del proyecto (sin ON DELETE CASCADE), ejecutar estas líneas
-- sobre tablas con hijas arrojará ORA-14705. Para el esquema actual, utilice
-- la Sección 2.1 o la Sección 2.2.
-- -----------------------------------------------------------------------------
-- Nivel 0 (tablas raíz - propagan el truncate a toda su jerarquía si hay ON DELETE CASCADE)
truncate table AGENCIAS_VIAJES cascade;
truncate table PROVEEDORES cascade;
truncate table ASESOR_VIAJES cascade;
truncate table AREAS_INTERES cascade;
truncate table PAISES cascade;
truncate table CLIENTES cascade;
truncate table VIAJEROS cascade;

-- Nivel 1
truncate table SOCIOS_NEGOCIO cascade;
truncate table AGENCIAS_PROVEEDORES cascade;
truncate table AGENCIAS_ASESORES cascade;
truncate table PAQUETE_TURISTICO cascade;
truncate table CIUDADES cascade;
truncate table PASAPORTES cascade;
truncate table REG_AGENCIAS cascade;
truncate table REG_PASAJEROS cascade;

-- Nivel 2
truncate table ESPECIALIZACION_DETALLE cascade;
truncate table CALENDARIO_ANUAL cascade;
truncate table HIST_PRECIOS cascade;
truncate table DET_SERVICIOS cascade;
truncate table ITINERARIOS cascade;
truncate table PAQUETE_CONTRATOS cascade;

-- Nivel 3 (tablas hoja)
truncate table DET_PASAJEROS cascade;
truncate table VALORACION_VIAJES cascade;


-- =============================================================================
-- SECCIÓN 3: REINICIO DE SECUENCIAS (OPCIONAL TRAS VACIAR REGISTROS)
-- =============================================================================
-- Ejecute estas líneas después de vaciar las tablas si va a volver a correr
-- scripts/02_dml_inserts.sql para que todos los IDs reinicien desde 1.
-- =============================================================================

-- Secuencias Sección 1 (Onassis Torrealba)
alter sequence seq_agen_viajes   restart start with 1;
alter sequence seq_provedores    restart start with 1;
alter sequence seq_asesor_viajes restart start with 1;
alter sequence seq_area_interes  restart start with 1;
alter sequence seq_paq_turist    restart start with 1;
alter sequence seq_espe_detalle  restart start with 1;
alter sequence seq_det_servicios restart start with 1;

-- Secuencias Sección 2 y 3 (Cristian Terán)
alter sequence seq_paises        restart start with 1;
alter sequence seq_clientes      restart start with 1;
alter sequence seq_viajeros      restart start with 1;
alter sequence seq_ciudades      restart start with 1;
alter sequence seq_paq_contrato  restart start with 1;

-- Secuencias opcionales (descomentar solo si fueron creadas en el esquema)
-- alter sequence seq_reg_agencia restart start with 1;
-- alter sequence seq_reg_pasajero restart start with 1;

--DROP CASCADE
drop table DET_PASAJEROS cascade constraints;
drop table VALORACION_VIAJES cascade constraints;

-- Nivel 2: Tablas intermedias (dependen de Nivel 1 y/o Nivel 0)
drop table ESPECIALIZACION_DETALLE cascade constraints;
drop table CALENDARIO_ANUAL cascade constraints;
drop table HIST_PRECIOS cascade constraints;
drop table DET_SERVICIOS cascade constraints;
drop table ITINERARIOS cascade constraints;
drop table PAQUETE_CONTRATOS cascade constraints;

-- Nivel 1: Tablas dependientes de Nivel 0
drop table SOCIOS_NEGOCIO cascade constraints;
drop table AGENCIAS_PROVEEDORES cascade constraints;
drop table AGENCIAS_ASESORES cascade constraints;
drop table PAQUETE_TURISTICO cascade constraints;
drop table CIUDADES cascade constraints;
drop table PASAPORTES cascade constraints;
drop table REG_AGENCIAS cascade constraints;
drop table REG_PASAJEROS cascade constraints;

-- Nivel 0: Tablas raíz / maestras (sin claves foráneas salientes)
drop table AGENCIAS_VIAJES cascade constraints;
drop table PROVEEDORES cascade constraints;
drop table ASESOR_VIAJES cascade constraints;
drop table AREAS_INTERES cascade constraints;
drop table PAISES cascade constraints;
drop table CLIENTES cascade constraints;
drop table VIAJEROS cascade constraints;
