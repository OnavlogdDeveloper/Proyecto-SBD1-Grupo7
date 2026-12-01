-- =============================================================================
-- PROYECTO DE BASE DE DATOS (SBD1) - GRUPO 7
-- REESTRUCTURACIÓN 02: ELIMINACIÓN DE TABLAS Y OBJETOS DDL (DROP)
-- Motor: Oracle Database 21c Express Edition (XE)
-- Propósito: Script auxiliar exclusivamente para eliminar tablas, vistas y
--            secuencias durante la reestructuración de la base de datos.
--
-- ADVERTENCIA: NO ejecutar este archivo completo de una sola vez.
--              Seleccione y ejecute únicamente la sección o línea individual
--              que necesite (Sección 1 o Sección 2, más Sección 3 si va a
--              volver a ejecutar scripts/01_ddl_estructura.sql).
-- =============================================================================


-- =============================================================================
-- SECCIÓN 1: ELIMINACIÓN INDIVIDUAL DE TABLAS (SIN CASCADA)
-- =============================================================================
-- Una línea individual por cada una de las 23 tablas del proyecto, ordenadas
-- estrictamente de hijas a padres (Nivel 3 -> Nivel 0) para evitar ORA-02449.
-- Puede ejecutar una sola línea o seleccionar todo el bloque secuencialmente.
-- =============================================================================

-- Nivel 3: Tablas hoja (sin tablas dependientes)
drop table DET_PASAJEROS;
drop table VALORACION_VIAJES;

-- Nivel 2: Tablas intermedias
drop table ESPECIALIZACION_DETALLE;
drop table CALENDARIO_ANUAL;
drop table HIST_PRECIOS;
drop table DET_SERVICIOS;
drop table ITINERARIOS;
drop table PAQUETE_CONTRATOS;

-- Nivel 1: Tablas dependientes de tablas raíz
drop table SOCIOS_NEGOCIO;
drop table AGENCIAS_PROVEEDORES;
drop table AGENCIAS_ASESORES;
drop table PAQUETE_TURISTICO;
drop table CIUDADES;
drop table PASAPORTES;
drop table REG_AGENCIAS;
drop table REG_PASAJEROS;

-- Nivel 0: Tablas raíz / maestras
drop table AGENCIAS_VIAJES;
drop table PROVEEDORES;
drop table ASESOR_VIAJES;
drop table AREAS_INTERES;
drop table PAISES;
drop table CLIENTES;
drop table VIAJEROS;


-- =============================================================================
-- SECCIÓN 2: ELIMINACIÓN DE TABLAS EN CASCADA (CASCADE CONSTRAINTS)
-- =============================================================================
-- Una línea individual por cada tabla usando CASCADE CONSTRAINTS.
-- Permite eliminar cualquier tabla de forma aislada o todas juntas sin
-- importar el orden de las claves foráneas (elimina automáticamente las FKs
-- que referencien a la tabla borrada).
-- =============================================================================

-- Nivel 3: Tablas hoja
drop table DET_PASAJEROS cascade constraints;
drop table VALORACION_VIAJES cascade constraints;

-- Nivel 2: Tablas intermedias
drop table ESPECIALIZACION_DETALLE cascade constraints;
drop table CALENDARIO_ANUAL cascade constraints;
drop table HIST_PRECIOS cascade constraints;
drop table DET_SERVICIOS cascade constraints;
drop table ITINERARIOS cascade constraints;
drop table PAQUETE_CONTRATOS cascade constraints;

-- Nivel 1: Tablas dependientes de tablas raíz
drop table SOCIOS_NEGOCIO cascade constraints;
drop table AGENCIAS_PROVEEDORES cascade constraints;
drop table AGENCIAS_ASESORES cascade constraints;
drop table PAQUETE_TURISTICO cascade constraints;
drop table CIUDADES cascade constraints;
drop table PASAPORTES cascade constraints;
drop table REG_AGENCIAS cascade constraints;
drop table REG_PASAJEROS cascade constraints;

-- Nivel 0: Tablas raíz / maestras
drop table AGENCIAS_VIAJES cascade constraints;
drop table PROVEEDORES cascade constraints;
drop table ASESOR_VIAJES cascade constraints;
drop table AREAS_INTERES cascade constraints;
drop table PAISES cascade constraints;
drop table CLIENTES cascade constraints;
drop table VIAJEROS cascade constraints;

-- Limpieza opcional de la papelera de Oracle XE (elimina objetos BIN$...)
purge recyclebin;


-- =============================================================================
-- SECCIÓN 3: ELIMINACIÓN DE VISTAS Y SECUENCIAS (COMPLEMENTO DE REESTRUCTURACIÓN)
-- =============================================================================
-- Indispensable ejecutar las líneas DROP SEQUENCE antes de volver a correr
-- scripts/01_ddl_estructura.sql, ya que CREATE SEQUENCE no soporta OR REPLACE
-- en Oracle 21c XE (evita ORA-00955).
-- =============================================================================

-- Vistas (6)
drop view VW_CATALOGO_PAQUETES;
drop view VW_ITINERARIO_DETALLADO;
drop view VW_SALIDAS_DISPONIBLES;
drop view VW_CONTRATOS_FACTURACION;
drop view VW_MANIFIESTO_VIAJEROS;
drop view VW_RANKING_DESTINOS;

-- Secuencias Sección 1 (Onassis Torrealba)
drop sequence seq_agen_viajes;
drop sequence seq_provedores;
drop sequence seq_asesor_viajes;
drop sequence seq_area_interes;
drop sequence seq_paq_turist;
drop sequence seq_espe_detalle;
drop sequence seq_det_servicios;

-- Secuencias Sección 2 y 3 (Cristian Terán)
drop sequence seq_paises;
drop sequence seq_clientes;
drop sequence seq_viajeros;
drop sequence seq_ciudades;
drop sequence seq_paq_contrato;

-- Secuencias opcionales (descomentar solo si fueron creadas en el esquema)
-- drop sequence seq_reg_agencia;
-- drop sequence seq_reg_pasajero;
