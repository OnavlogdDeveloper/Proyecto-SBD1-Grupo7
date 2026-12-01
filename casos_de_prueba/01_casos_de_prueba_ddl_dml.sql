-- =============================================================================
-- PROYECTO DE BASE DE DATOS (SBD1) - GRUPO 7
-- CASOS DE PRUEBA 01: VALIDACIÓN DE CONSTRAINTS Y REGLAS DE INTEGRIDAD (DDL)
-- Motor: Oracle Database 21c Express Edition (XE)
-- Prerrequisito: Haber ejecutado scripts/01_ddl_estructura.sql y
--                scripts/02_dml_inserts.sql (10 registros base por tabla).
--
-- Descripción: Casos de prueba POSITIVOS (Sección 0: 1 INSERT válido por tabla)
--              y NEGATIVOS (Secciones 1 a 3: 1 INSERT fallido por constraint)
--              para la defensa de la Entrega 2.
--              Cada sentencia incluye ROLLBACK inmediato para garantizar que
--              nunca se persistan datos de prueba en la base de datos.
--
-- Reglas de Integridad DDL cubiertas:
--   RI-03, RI-04, RI-05, RI-06, RI-07 (checks), RI-08, RI-09 (índice activo),
--   RI-10, RI-11 (unique secuencia), RI-12 (checks/unique), RI-15, RI-16.
--
-- Códigos de error esperados en Oracle 21c XE (pruebas negativas):
--   ORA-00001 -> Violación de PRIMARY KEY, UNIQUE o índice único
--   ORA-01400 -> Violación de NOT NULL
--   ORA-02290 -> Violación de CHECK
--   ORA-02291 -> Violación de FOREIGN KEY (clave padre no encontrada)
-- =============================================================================


-- =============================================================================
-- SECCIÓN 0: CASOS DE PRUEBA POSITIVOS (1 INSERT VÁLIDO POR CADA TABLA)
-- =============================================================================
-- Cada INSERT cumple al 100 % todas las reglas de integridad y constraints
-- implementados en 01_ddl_estructura.sql y referencia registros padre ya
-- existentes en 02_dml_inserts.sql, por lo que puede ejecutarse de forma
-- individual o en bloque. Todos usan IDs explícitos (50 / 80) para no alterar
-- las secuencias y concluyen con ROLLBACK para dejar la BD intacta.
-- Resultado esperado en todos los casos: "1 row inserted." seguido de ROLLBACK.
-- =============================================================================

-- CP-POS-01 | Tabla: AGENCIAS_VIAJES | INSERT válido (PK nueva y NOT NULL completos)
insert into AGENCIAS_VIAJES (id, nombre, pagina_web, mision_descripcion)
values (50, 'Horizonte Global Travel', 'www.horizonteglobal.com', 'Agencia especializada en circuitos culturales y ecologicos.');
rollback;

-- CP-POS-02 | Tabla: PROVEEDORES | INSERT válido (RI-06 tipo permitido, RIF único)
insert into PROVEEDORES (id_empresa, rif, nombre, tipo)
values (50, 55667788, 'Copa Airlines', 'LINEAS_AEREAS');
rollback;

-- CP-POS-03 | Tabla: ASESOR_VIAJES | INSERT válido (PK y doc_identidad únicos)
insert into ASESOR_VIAJES (id, doc_identidad, nombre, apellido)
values (50, 5050, 'Andres', 'Mendoza');
rollback;

-- CP-POS-04 | Tabla: AREAS_INTERES | INSERT válido (PK nueva y NOT NULL completos)
insert into AREAS_INTERES (id, nombre, descripcion)
values (50, 'Turismo Deportivo', 'Viajes para asistir a eventos deportivos internacionales.');
rollback;

-- CP-POS-05 | Tabla: SOCIOS_NEGOCIO | INSERT válido (RI-08 fecha_fin > fecha_inicio; RI-10 8 > 3)
insert into SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin)
values (date '2026-01-10', 8, 3, date '2026-12-31');
rollback;

-- CP-POS-06 | Tabla: AGENCIAS_PROVEEDORES | INSERT válido (RI-08 fecha_fin > fecha_inicio y FKs válidas)
insert into AGENCIAS_PROVEEDORES (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin)
values (date '2026-01-15', 1, 4, date '2026-12-31');
rollback;

-- CP-POS-07 | Tabla: AGENCIAS_ASESORES | INSERT válido (RI-08 fecha_fin > fecha_inicio y FKs válidas)
insert into AGENCIAS_ASESORES (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin)
values (date '2026-01-15', 1, 5, date '2026-12-31');
rollback;

-- CP-POS-08 | Tabla: PAQUETE_TURISTICO | INSERT válido (RI-07 cantidad_personas > 0 y duracion_total_dias > 0)
insert into PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
values (50, 1, 'Escapada Mediterranea', 'Circuito cultural por costas del Mediterraneo.', 6, 7);
rollback;

-- CP-POS-09 | Tabla: ESPECIALIZACION_DETALLE | INSERT válido (todas las FKs y chk_espdet_paq_ag válidos)
insert into ESPECIALIZACION_DETALLE (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios)
values (50, 3, 1, 1, 1, 'Especializacion cultural valida para paquete 1.');
rollback;

-- CP-POS-10 | Tabla: CALENDARIO_ANUAL | INSERT válido (PK nueva y FK compuesta válida hacia paquete (1, 1))
insert into CALENDARIO_ANUAL (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion)
values (date '2026-12-20', 1, 1, 'Salida especial de fin de ano.');
rollback;

-- CP-POS-11 | Tabla: HIST_PRECIOS | INSERT válido (RI-07 costo > 0, RI-08 fecha_fin NULL, RI-09 única tarifa activa en paquete (1, 1))
insert into HIST_PRECIOS (fecha_inicio, id_paq_turist, id_agencia_viajes, fecha_fin, cost_base_dia)
values (date '2026-01-01', 1, 1, null, 175.50);
rollback;

-- CP-POS-12 | Tabla: DET_SERVICIOS | INSERT válido (RI-06 tipo_servicio y comida dentro del dominio)
insert into DET_SERVICIOS (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion)
values (50, 1, 1, 'ALOJAMIENTO', 'S', 'Estadia en resort 5 estrellas con desayuno incluido.');
rollback;

-- CP-POS-13 | Tabla: PAISES | INSERT válido (RI-06 dominios válidos y RI-16 coherencia EUR <-> EU)
insert into PAISES (id, nombre, region_tour, nacionalidad, continente)
values (50, 'Portugal', 'EUR', 'Portugues', 'EU');
rollback;

-- CP-POS-14 | Tabla: CLIENTES | INSERT válido (RI-05 NATURAL con primer_apellido y segundo_apellido NULL; RI-06 tipo válido)
insert into CLIENTES (id_general, nombre, doc_identidad_rif, tipo, primer_apellido, segundo_apellido)
values (50, 'Elena', 55443322, 'NATURAL', 'Vargas', null);
rollback;

-- CP-POS-15 | Tabla: VIAJEROS | INSERT válido (RI-06 genero válido 'M')
insert into VIAJEROS (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre)
values (50, 'Mateo', 'Castillo', 'Rojas', 'M', date '1994-04-18', 'Daniel');
rollback;

-- CP-POS-16 | Tabla: CIUDADES | INSERT válido (PK compuesta nueva y FK hacia país 2 España)
insert into CIUDADES (id, id_pais, nombre, descrip_turist)
values (50, 2, 'Barcelona', 'Arquitectura modernista, playas y gastronomia.');
rollback;

-- CP-POS-17 | Tabla: PASAPORTES | INSERT válido (RI-15 numero > 0 y (numero, id_pais) único; doble nacionalidad viajero 1)
insert into PASAPORTES (id_viajero, id_pais, numero)
values (1, 2, 20000050);
rollback;

-- CP-POS-18 | Tabla: ITINERARIOS | INSERT válido (RI-07 secuencia >= 1 y estadia > 0; RI-11 secuencia 2 libre en paquete (1, 1))
insert into ITINERARIOS (id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias)
values (1, 1, 2, 2, 2, 3);
rollback;

-- CP-POS-19 | Tabla: REG_AGENCIAS | INSERT válido (RI-04 par (1, 2) nuevo y nro_cliente = 50 único)
insert into REG_AGENCIAS (id_agen_viajes, id_cliente, fecha_registro, nro_cliente)
values (1, 2, date '2026-01-10', 50);
rollback;

-- CP-POS-20 | Tabla: REG_PASAJEROS | INSERT válido (RI-04 par (1, 2) nuevo y nro_viajero = 50 único)
insert into REG_PASAJEROS (id_agen_viaje, id_viajero, fecha_registro, nro_viajero)
values (1, 2, date '2026-01-10', 50);
rollback;

-- CP-POS-21 | Tabla: PAQUETE_CONTRATOS | INSERT válido (RI-03 NOT NULL, RI-07 costo > 0, RI-12 factura única y cronología válida)
insert into PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
values (50, 1, 1, date '2026-02-05', date '2026-02-01', 1750.00, 80, 11, 1, date '2026-06-15');
rollback;

-- CP-POS-22 | Tabla: DET_PASAJEROS | INSERT válido (viajero 2 nuevo en contrato existente (1, 1, 1))
insert into DET_PASAJEROS (id_vjro, id_pqte_contr, id_pqte_turist, id_agen_vje)
values (2, 1, 1, 1);
rollback;

-- CP-POS-23 | Tabla: VALORACION_VIAJES | INSERT válido (RI-03 contrato aprobado (1, 1, 1) valorando ciudad (2, 2))
insert into VALORACION_VIAJES (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor)
values (1, 1, 1, 2, 2, 9);
rollback;


-- =============================================================================
-- SECCIÓN 1: ONASSIS TORREALBA (PRUEBAS NEGATIVAS - TABLAS 1 A 12)
-- =============================================================================

-- -----------------------------------------------------------------------------
-- TABLA 1: AGENCIAS_VIAJES
-- Constraints: pk_agencias_viajes (PK), NOT NULL
-- -----------------------------------------------------------------------------

-- CP-01 | Tabla: AGENCIAS_VIAJES | Constraint: pk_agencias_viajes (PK)
-- Resultado esperado: ORA-00001 (id = 1 ya existe)
insert into AGENCIAS_VIAJES (id, nombre, pagina_web, mision_descripcion)
values (1, 'Agencia Duplicada', 'www.duplicada.com', 'Prueba de clave primaria duplicada.');
rollback;

-- CP-02 | Tabla: AGENCIAS_VIAJES | Constraint: NOT NULL en nombre
-- Resultado esperado: ORA-01400 (no se puede insertar NULL en nombre)
insert into AGENCIAS_VIAJES (id, nombre, pagina_web, mision_descripcion)
values (99, null, 'www.sinnombre.com', 'Prueba de atributo obligatorio nulo.');
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 2: PROVEEDORES (RI-06)
-- Constraints: pk_proveedores (PK), uq_prov_rif (UNIQUE), chk_prov_tipo (CHECK)
-- -----------------------------------------------------------------------------

-- CP-03 | Tabla: PROVEEDORES | Constraint: pk_proveedores (PK)
-- Resultado esperado: ORA-00001 (id_empresa = 1 ya existe)
insert into PROVEEDORES (id_empresa, rif, nombre, tipo)
values (1, 99999991, 'Hotel Prueba PK', 'HOTELES');
rollback;

-- CP-04 | Tabla: PROVEEDORES | Constraint: uq_prov_rif (UNIQUE)
-- Resultado esperado: ORA-00001 (rif = 12345678 ya pertenece a Avianca)
insert into PROVEEDORES (id_empresa, rif, nombre, tipo)
values (99, 12345678, 'Hotel RIF Duplicado', 'HOTELES');
rollback;

-- CP-05 | Tabla: PROVEEDORES | Regla: RI-06 | Constraint: chk_prov_tipo (CHECK)
-- Resultado esperado: ORA-02290 ('TRENES' fuera del dominio permitido)
insert into PROVEEDORES (id_empresa, rif, nombre, tipo)
values (99, 99999992, 'Eurostar Prueba', 'TRENES');
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 3: ASESOR_VIAJES
-- Constraints: pk_asesor_viajes (PK), uq_asesor_doc_ident (UNIQUE)
-- -----------------------------------------------------------------------------

-- CP-06 | Tabla: ASESOR_VIAJES | Constraint: pk_asesor_viajes (PK)
-- Resultado esperado: ORA-00001 (id = 1 ya existe)
insert into ASESOR_VIAJES (id, doc_identidad, nombre, apellido)
values (1, 9999, 'Prueba', 'Duplicado');
rollback;

-- CP-07 | Tabla: ASESOR_VIAJES | Constraint: uq_asesor_doc_ident (UNIQUE)
-- Resultado esperado: ORA-00001 (doc_identidad = 1001 ya pertenece a Carlos Pérez)
insert into ASESOR_VIAJES (id, doc_identidad, nombre, apellido)
values (99, 1001, 'Otro', 'Asesor');
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 4: AREAS_INTERES
-- Constraints: pk_areas_interes (PK), NOT NULL
-- -----------------------------------------------------------------------------

-- CP-08 | Tabla: AREAS_INTERES | Constraint: pk_areas_interes (PK)
-- Resultado esperado: ORA-00001 (id = 1 ya existe)
insert into AREAS_INTERES (id, nombre, descripcion)
values (1, 'Area Duplicada', 'Prueba de clave primaria duplicada.');
rollback;

-- CP-09 | Tabla: AREAS_INTERES | Constraint: NOT NULL en descripcion
-- Resultado esperado: ORA-01400 (no se puede insertar NULL en descripcion)
insert into AREAS_INTERES (id, nombre, descripcion)
values (99, 'Area Sin Descripcion', null);
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 5: SOCIOS_NEGOCIO (RI-08, RI-10)
-- Constraints: pk_socios_negocio (PK), fk_soc_agencia (FK), fk_soc_socio (FK),
--              chk_soc_fechas (CHECK - RI-08), chk_soc_orden (CHECK - RI-10)
-- -----------------------------------------------------------------------------

-- CP-10 | Tabla: SOCIOS_NEGOCIO | Constraint: pk_socios_negocio (PK)
-- Resultado esperado: ORA-00001 ((2023-01-01, 2, 1) ya existe)
insert into SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin)
values (date '2023-01-01', 2, 1, date '2024-01-01');
rollback;

-- CP-11 | Tabla: SOCIOS_NEGOCIO | Constraint: fk_soc_agencia (FK)
-- Resultado esperado: ORA-02291 (agencia 99 no existe; cumple 99 > 1)
insert into SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin)
values (date '2025-01-01', 99, 1, null);
rollback;

-- CP-12 | Tabla: SOCIOS_NEGOCIO | Constraint: fk_soc_socio (FK)
-- Resultado esperado: ORA-02291 (socio 0 no existe; cumple 2 > 0 y agencia 2 existe)
insert into SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin)
values (date '2025-01-01', 2, 0, null);
rollback;

-- CP-13 | Tabla: SOCIOS_NEGOCIO | Regla: RI-08 | Constraint: chk_soc_fechas (CHECK)
-- Resultado esperado: ORA-02290 (fecha_fin menor que fecha_inicio)
insert into SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin)
values (date '2025-06-01', 5, 2, date '2025-05-01');
rollback;

-- CP-14 | Tabla: SOCIOS_NEGOCIO | Regla: RI-08 | Constraint: chk_soc_fechas (CHECK)
-- Resultado esperado: ORA-02290 (fecha_fin igual a fecha_inicio; debe ser estrictamente mayor)
insert into SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin)
values (date '2025-06-01', 5, 2, date '2025-06-01');
rollback;

-- CP-15 | Tabla: SOCIOS_NEGOCIO | Regla: RI-10 | Constraint: chk_soc_orden (CHECK)
-- Resultado esperado: ORA-02290 (autorrelación: id_agencia = id_socio)
insert into SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin)
values (date '2025-01-01', 3, 3, null);
rollback;

-- CP-16 | Tabla: SOCIOS_NEGOCIO | Regla: RI-10 | Constraint: chk_soc_orden (CHECK)
-- Resultado esperado: ORA-02290 (duplicidad simétrica / orden invertido: id_agencia < id_socio)
insert into SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin)
values (date '2025-01-01', 1, 2, null);
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 6: AGENCIAS_PROVEEDORES (RI-08)
-- Constraints: pk_agencias_proveedores (PK), fk_agprov_agencia (FK),
--              fk_agprov_proveedor (FK), chk_agprov_fechas (CHECK - RI-08)
-- -----------------------------------------------------------------------------

-- CP-17 | Tabla: AGENCIAS_PROVEEDORES | Constraint: pk_agencias_proveedores (PK)
-- Resultado esperado: ORA-00001 ((2023-01-01, 1, 1) ya existe)
insert into AGENCIAS_PROVEEDORES (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin)
values (date '2023-01-01', 1, 1, date '2024-01-01');
rollback;

-- CP-18 | Tabla: AGENCIAS_PROVEEDORES | Constraint: fk_agprov_agencia (FK)
-- Resultado esperado: ORA-02291 (agencia 99 no existe)
insert into AGENCIAS_PROVEEDORES (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin)
values (date '2025-01-01', 99, 1, null);
rollback;

-- CP-19 | Tabla: AGENCIAS_PROVEEDORES | Constraint: fk_agprov_proveedor (FK)
-- Resultado esperado: ORA-02291 (proveedor 99 no existe)
insert into AGENCIAS_PROVEEDORES (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin)
values (date '2025-01-01', 1, 99, null);
rollback;

-- CP-20 | Tabla: AGENCIAS_PROVEEDORES | Regla: RI-08 | Constraint: chk_agprov_fechas (CHECK)
-- Resultado esperado: ORA-02290 (fecha_fin <= fecha_inicio)
insert into AGENCIAS_PROVEEDORES (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin)
values (date '2025-06-01', 1, 2, date '2025-05-01');
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 7: AGENCIAS_ASESORES (RI-08)
-- Constraints: pk_agencias_asesores (PK), fk_agases_agencia (FK),
--              fk_agases_asesor (FK), chk_agases_fechas (CHECK - RI-08)
-- -----------------------------------------------------------------------------

-- CP-21 | Tabla: AGENCIAS_ASESORES | Constraint: pk_agencias_asesores (PK)
-- Resultado esperado: ORA-00001 ((2023-01-01, 1, 1) ya existe)
insert into AGENCIAS_ASESORES (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin)
values (date '2023-01-01', 1, 1, date '2024-01-01');
rollback;

-- CP-22 | Tabla: AGENCIAS_ASESORES | Constraint: fk_agases_agencia (FK)
-- Resultado esperado: ORA-02291 (agencia 99 no existe)
insert into AGENCIAS_ASESORES (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin)
values (date '2025-01-01', 99, 1, null);
rollback;

-- CP-23 | Tabla: AGENCIAS_ASESORES | Constraint: fk_agases_asesor (FK)
-- Resultado esperado: ORA-02291 (asesor 99 no existe)
insert into AGENCIAS_ASESORES (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin)
values (date '2025-01-01', 1, 99, null);
rollback;

-- CP-24 | Tabla: AGENCIAS_ASESORES | Regla: RI-08 | Constraint: chk_agases_fechas (CHECK)
-- Resultado esperado: ORA-02290 (fecha_fin igual a fecha_inicio)
insert into AGENCIAS_ASESORES (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin)
values (date '2025-06-01', 1, 2, date '2025-06-01');
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 8: PAQUETE_TURISTICO (RI-07)
-- Constraints: pk_paquete_turistico (PK), fk_paq_agencia (FK),
--              chk_paq_cant_pers (CHECK - RI-07), chk_paq_duracion (CHECK - RI-07)
-- -----------------------------------------------------------------------------

-- CP-25 | Tabla: PAQUETE_TURISTICO | Constraint: pk_paquete_turistico (PK)
-- Resultado esperado: ORA-00001 ((1, 1) ya existe)
insert into PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
values (1, 1, 'Paquete Duplicado', 'Prueba PK duplicada.', 2, 5);
rollback;

-- CP-26 | Tabla: PAQUETE_TURISTICO | Constraint: fk_paq_agencia (FK)
-- Resultado esperado: ORA-02291 (agencia 99 no existe)
insert into PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
values (99, 99, 'Paquete Sin Agencia', 'Prueba FK agencia.', 2, 5);
rollback;

-- CP-27 | Tabla: PAQUETE_TURISTICO | Regla: RI-07 | Constraint: chk_paq_cant_pers (CHECK)
-- Resultado esperado: ORA-02290 (cantidad_personas = 0; debe ser NULL o > 0)
insert into PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
values (99, 1, 'Paquete Cero Personas', 'Prueba RI-07 cantidad_personas.', 0, 5);
rollback;

-- CP-28 | Tabla: PAQUETE_TURISTICO | Regla: RI-07 | Constraint: chk_paq_duracion (CHECK)
-- Resultado esperado: ORA-02290 (duracion_total_dias <= 0)
insert into PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
values (99, 1, 'Paquete Cero Dias', 'Prueba RI-07 duracion_total_dias.', 4, 0);
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 9: ESPECIALIZACION_DETALLE
-- Constraints: pk_especializacion_detalle (PK), fk_espdet_especializacion (FK),
--              fk_espdet_agencia (FK), fk_espdet_paquete (FK),
--              fk_espdet_asesor (FK), chk_espdet_paq_ag (CHECK)
-- -----------------------------------------------------------------------------

-- CP-29 | Tabla: ESPECIALIZACION_DETALLE | Constraint: pk_especializacion_detalle (PK)
-- Resultado esperado: ORA-00001 ((1, 1) ya existe)
insert into ESPECIALIZACION_DETALLE (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios)
values (1, 1, 1, 1, 1, 'Prueba PK duplicada.');
rollback;

-- CP-30 | Tabla: ESPECIALIZACION_DETALLE | Constraint: fk_espdet_especializacion (FK)
-- Resultado esperado: ORA-02291 (área de interés 99 no existe)
insert into ESPECIALIZACION_DETALLE (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios)
values (99, 99, 1, 1, 1, 'Prueba FK especializacion.');
rollback;

-- CP-31 | Tabla: ESPECIALIZACION_DETALLE | Constraint: fk_espdet_paquete (FK compuesta)
-- Resultado esperado: ORA-02291 (agencia 1 existe, pero el paquete 2 pertenece a agencia 2, no a agencia 1)
insert into ESPECIALIZACION_DETALLE (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios)
values (99, 1, 1, 2, 1, 'Prueba FK compuesta paquete-agencia.');
rollback;

-- CP-32 | Tabla: ESPECIALIZACION_DETALLE | Constraint: fk_espdet_asesor (FK)
-- Resultado esperado: ORA-02291 (asesor 99 no existe)
insert into ESPECIALIZACION_DETALLE (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios)
values (99, 1, 1, 1, 99, 'Prueba FK asesor.');
rollback;

-- CP-33 | Tabla: ESPECIALIZACION_DETALLE | Constraint: NOT NULL / chk_espdet_paq_ag
-- Resultado esperado: ORA-01400 (id_agencia_viajes NULL con paquete informado; NOT NULL se evalúa antes del CHECK)
insert into ESPECIALIZACION_DETALLE (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios)
values (99, 1, null, 1, 1, 'Prueba agencia nula con paquete informado.');
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 10: CALENDARIO_ANUAL
-- Constraints: pk_calendario_anual (PK), fk_cal_paquete (FK)
-- -----------------------------------------------------------------------------

-- CP-34 | Tabla: CALENDARIO_ANUAL | Constraint: pk_calendario_anual (PK)
-- Resultado esperado: ORA-00001 ((2024-01-15, 1, 1) ya existe)
insert into CALENDARIO_ANUAL (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion)
values (date '2024-01-15', 1, 1, 'Prueba PK duplicada.');
rollback;

-- CP-35 | Tabla: CALENDARIO_ANUAL | Constraint: fk_cal_paquete (FK compuesta)
-- Resultado esperado: ORA-02291 (paquete (99, 1) no existe)
insert into CALENDARIO_ANUAL (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion)
values (date '2026-12-20', 99, 1, 'Prueba FK paquete inexistente.');
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 11: HIST_PRECIOS (RI-07, RI-08, RI-09)
-- Constraints: pk_hist_precios (PK), fk_hist_paquete (FK),
--              chk_hist_fechas (CHECK - RI-08), chk_hist_costo (CHECK - RI-07),
--              uq_hist_precio_activo (UNIQUE INDEX funcional - RI-09 parcial)
-- -----------------------------------------------------------------------------

-- CP-36 | Tabla: HIST_PRECIOS | Constraint: pk_hist_precios (PK)
-- Resultado esperado: ORA-00001 ((2023-01-01, 1, 1) ya existe)
insert into HIST_PRECIOS (fecha_inicio, id_paq_turist, id_agencia_viajes, fecha_fin, cost_base_dia)
values (date '2023-01-01', 1, 1, date '2023-12-31', 150.00);
rollback;

-- CP-37 | Tabla: HIST_PRECIOS | Constraint: fk_hist_paquete (FK)
-- Resultado esperado: ORA-02291 (paquete (99, 1) no existe)
insert into HIST_PRECIOS (fecha_inicio, id_paq_turist, id_agencia_viajes, fecha_fin, cost_base_dia)
values (date '2026-01-01', 99, 1, null, 150.00);
rollback;

-- CP-38 | Tabla: HIST_PRECIOS | Regla: RI-08 | Constraint: chk_hist_fechas (CHECK)
-- Resultado esperado: ORA-02290 (fecha_fin <= fecha_inicio)
insert into HIST_PRECIOS (fecha_inicio, id_paq_turist, id_agencia_viajes, fecha_fin, cost_base_dia)
values (date '2026-06-01', 1, 1, date '2026-05-01', 150.00);
rollback;

-- CP-39 | Tabla: HIST_PRECIOS | Regla: RI-07 | Constraint: chk_hist_costo (CHECK)
-- Resultado esperado: ORA-02290 (cost_base_dia <= 0)
insert into HIST_PRECIOS (fecha_inicio, id_paq_turist, id_agencia_viajes, fecha_fin, cost_base_dia)
values (date '2026-01-01', 1, 1, date '2026-12-31', 0);
rollback;

-- CP-40 | Tabla: HIST_PRECIOS | Regla: RI-09 | Índice Único: uq_hist_precio_activo
-- Resultado esperado: ORA-00001 (paquete (2, 2) ya tiene una tarifa activa con fecha_fin IS NULL)
insert into HIST_PRECIOS (fecha_inicio, id_paq_turist, id_agencia_viajes, fecha_fin, cost_base_dia)
values (date '2026-01-01', 2, 2, null, 250.00);
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 12: DET_SERVICIOS (RI-06)
-- Constraints: pk_det_servicios (PK), fk_detserv_paq (FK),
--              chk_detserv_tipo (CHECK - RI-06), chk_detserv_com (CHECK - RI-06)
-- -----------------------------------------------------------------------------

-- CP-41 | Tabla: DET_SERVICIOS | Constraint: pk_det_servicios (PK)
-- Resultado esperado: ORA-00001 ((1, 1, 1) ya existe)
insert into DET_SERVICIOS (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion)
values (1, 1, 1, 'BOLETOS', 'S', 'Prueba PK duplicada.');
rollback;

-- CP-42 | Tabla: DET_SERVICIOS | Constraint: fk_detserv_paq (FK)
-- Resultado esperado: ORA-02291 (paquete (99, 1) no existe)
insert into DET_SERVICIOS (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion)
values (99, 99, 1, 'BOLETOS', 'S', 'Prueba FK paquete.');
rollback;

-- CP-43 | Tabla: DET_SERVICIOS | Regla: RI-06 | Constraint: chk_detserv_tipo (CHECK)
-- Resultado esperado: ORA-02290 ('SEGUROS' fuera de ('BOLETOS', 'ALQ_CARROS', 'ALOJAMIENTO'))
insert into DET_SERVICIOS (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion)
values (99, 1, 1, 'SEGUROS', 'S', 'Prueba tipo_servicio invalido.');
rollback;

-- CP-44 | Tabla: DET_SERVICIOS | Regla: RI-06 | Constraint: chk_detserv_com (CHECK)
-- Resultado esperado: ORA-02290 ('X' fuera de ('S', 'N') o NULL)
insert into DET_SERVICIOS (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion)
values (99, 1, 1, 'BOLETOS', 'X', 'Prueba indicador comida invalido.');
rollback;


-- =============================================================================
-- SECCIÓN 2: CRISTIAN TERÁN (TABLAS 13 A 17)
-- =============================================================================

-- -----------------------------------------------------------------------------
-- TABLA 13: PAISES (RI-06, RI-16)
-- Constraints: PK (id), UNIQUE (nombre), list_region (CHECK - RI-06),
--              list_continente (CHECK - RI-06), chk_comb_reg_cont (CHECK - RI-16)
-- -----------------------------------------------------------------------------

-- CP-45 | Tabla: PAISES | Constraint: PRIMARY KEY (id)
-- Resultado esperado: ORA-00001 (id = 1 ya pertenece a Venezuela)
insert into PAISES (id, nombre, region_tour, nacionalidad, continente)
values (1, 'Narnia', 'EUR', 'Narniano', 'EU');
rollback;

-- CP-46 | Tabla: PAISES | Constraint: UNIQUE (nombre)
-- Resultado esperado: ORA-00001 (nombre 'Venezuela' ya existe)
insert into PAISES (id, nombre, region_tour, nacionalidad, continente)
values (99, 'Venezuela', 'MCSA', 'Venezolano', 'AM');
rollback;

-- CP-47 | Tabla: PAISES | Regla: RI-06 | Constraint: list_region (CHECK)
-- Resultado esperado: ORA-02290 ('ANT' no pertenece al dominio de region_tour)
insert into PAISES (id, nombre, region_tour, nacionalidad, continente)
values (99, 'Atlantida', 'ANT', 'Atlante', 'EU');
rollback;

-- CP-48 | Tabla: PAISES | Regla: RI-06 | Constraint: list_continente (CHECK)
-- Resultado esperado: ORA-02290 ('XX' no pertenece al dominio de continente)
insert into PAISES (id, nombre, region_tour, nacionalidad, continente)
values (99, 'Atlantida', 'EUR', 'Atlante', 'XX');
rollback;

-- CP-49 | Tabla: PAISES | Regla: RI-16 | Constraint: chk_comb_reg_cont (CHECK cruzado)
-- Resultado esperado: ORA-02290 ('EUR' y 'AM' son válidos por separado, pero incoherentes entre sí)
insert into PAISES (id, nombre, region_tour, nacionalidad, continente)
values (99, 'Atlantida', 'EUR', 'Atlante', 'AM');
rollback;

-- CP-50 | Tabla: PAISES | Regla: RI-16 | Constraint: chk_comb_reg_cont (CHECK cruzado)
-- Resultado esperado: ORA-02290 ('ANZP' solo corresponde a 'OC', no a 'EU')
insert into PAISES (id, nombre, region_tour, nacionalidad, continente)
values (98, 'Wakanda', 'ANZP', 'Wakandiano', 'EU');
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 14: CLIENTES (RI-05, RI-06)
-- Constraints: PK (id_general), UNIQUE (doc_identidad_rif),
--              tipo_clte (CHECK - RI-06), chk_clte_apellidos (CHECK - RI-05)
-- -----------------------------------------------------------------------------

-- CP-51 | Tabla: CLIENTES | Constraint: PRIMARY KEY (id_general)
-- Resultado esperado: ORA-00001 (id_general = 1 ya existe)
insert into CLIENTES (id_general, nombre, doc_identidad_rif, tipo, primer_apellido, segundo_apellido)
values (1, 'Carlos', 99999991, 'NATURAL', 'Silva', 'Mendez');
rollback;

-- CP-52 | Tabla: CLIENTES | Constraint: UNIQUE (doc_identidad_rif)
-- Resultado esperado: ORA-00001 (doc_identidad_rif = 12345678 ya pertenece a Juan Pérez)
insert into CLIENTES (id_general, nombre, doc_identidad_rif, tipo, primer_apellido, segundo_apellido)
values (99, 'Carlos', 12345678, 'NATURAL', 'Silva', 'Mendez');
rollback;

-- CP-53 | Tabla: CLIENTES | Regla: RI-06 | Constraint: tipo_clte (CHECK)
-- Resultado esperado: ORA-02290 ('MIXTO' fuera de ('NATURAL', 'JURIDICO'))
insert into CLIENTES (id_general, nombre, doc_identidad_rif, tipo, primer_apellido, segundo_apellido)
values (99, 'Carlos', 99999992, 'MIXTO', 'Silva', null);
rollback;

-- CP-54 | Tabla: CLIENTES | Regla: RI-05 | Constraint: chk_clte_apellidos (CHECK)
-- Resultado esperado: ORA-02290 (cliente NATURAL sin primer_apellido)
insert into CLIENTES (id_general, nombre, doc_identidad_rif, tipo, primer_apellido, segundo_apellido)
values (99, 'Carlos', 99999993, 'NATURAL', null, null);
rollback;

-- CP-55 | Tabla: CLIENTES | Regla: RI-05 | Constraint: chk_clte_apellidos (CHECK)
-- Resultado esperado: ORA-02290 (cliente JURIDICO con primer_apellido no nulo)
insert into CLIENTES (id_general, nombre, doc_identidad_rif, tipo, primer_apellido, segundo_apellido)
values (98, 'Corporacion Prueba C.A.', 99999994, 'JURIDICO', 'Perez', null);
rollback;

-- CP-56 | Tabla: CLIENTES | Regla: RI-05 | Constraint: chk_clte_apellidos (CHECK)
-- Resultado esperado: ORA-02290 (cliente JURIDICO con segundo_apellido no nulo)
insert into CLIENTES (id_general, nombre, doc_identidad_rif, tipo, primer_apellido, segundo_apellido)
values (97, 'Corporacion Prueba 2 C.A.', 99999995, 'JURIDICO', null, 'Gomez');
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 15: VIAJEROS (RI-06)
-- Constraints: PK (id_general), list_genero (CHECK - RI-06)
-- -----------------------------------------------------------------------------

-- CP-57 | Tabla: VIAJEROS | Constraint: PRIMARY KEY (id_general)
-- Resultado esperado: ORA-00001 (id_general = 1 ya existe)
insert into VIAJEROS (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre)
values (1, 'Lucas', 'Mora', 'Diaz', 'M', date '1990-01-01', null);
rollback;

-- CP-58 | Tabla: VIAJEROS | Regla: RI-06 | Constraint: list_genero (CHECK)
-- Resultado esperado: ORA-02290 ('X' fuera de ('F', 'M'))
insert into VIAJEROS (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre)
values (99, 'Lucas', 'Mora', 'Diaz', 'X', date '1990-01-01', null);
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 16: CIUDADES
-- Constraints: id_ciudad (PK), fk_pais (FK)
-- -----------------------------------------------------------------------------

-- CP-59 | Tabla: CIUDADES | Constraint: id_ciudad (PK compuesta)
-- Resultado esperado: ORA-00001 ((1, 1) ya pertenece a Caracas)
insert into CIUDADES (id, id_pais, nombre, descrip_turist)
values (1, 1, 'Valencia', 'Prueba PK duplicada en ciudades.');
rollback;

-- CP-60 | Tabla: CIUDADES | Constraint: fk_pais (FK)
-- Resultado esperado: ORA-02291 (país 99 no existe)
insert into CIUDADES (id, id_pais, nombre, descrip_turist)
values (99, 99, 'Ciudad Inexistente', 'Prueba FK pais.');
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 17: PASAPORTES (RI-15)
-- Constraints: pk_pasaporte (PK), fk_viajero (FK), fk_pasaport_pais (FK),
--              unq_pasaporte_nro_pais (UNIQUE - RI-15), chk_numero (CHECK - RI-15)
-- -----------------------------------------------------------------------------

-- CP-61 | Tabla: PASAPORTES | Constraint: pk_pasaporte (PK)
-- Resultado esperado: ORA-00001 ((1, 1) ya existe)
insert into PASAPORTES (id_viajero, id_pais, numero)
values (1, 1, 99999991);
rollback;

-- CP-62 | Tabla: PASAPORTES | Constraint: fk_viajero (FK)
-- Resultado esperado: ORA-02291 (viajero 99 no existe)
insert into PASAPORTES (id_viajero, id_pais, numero)
values (99, 1, 99999992);
rollback;

-- CP-63 | Tabla: PASAPORTES | Constraint: fk_pasaport_pais (FK)
-- Resultado esperado: ORA-02291 (país 99 no existe)
insert into PASAPORTES (id_viajero, id_pais, numero)
values (1, 99, 99999993);
rollback;

-- CP-64 | Tabla: PASAPORTES | Regla: RI-15 | Constraint: unq_pasaporte_nro_pais (UNIQUE)
-- Resultado esperado: ORA-00001 (numero = 10000001 en país 1 ya pertenece al viajero 1)
insert into PASAPORTES (id_viajero, id_pais, numero)
values (2, 1, 10000001);
rollback;

-- CP-65 | Tabla: PASAPORTES | Regla: RI-15 | Constraint: chk_numero (CHECK)
-- Resultado esperado: ORA-02290 (numero <= 0)
insert into PASAPORTES (id_viajero, id_pais, numero)
values (2, 1, 0);
rollback;


-- =============================================================================
-- SECCIÓN 3: CRISTIAN TERÁN (TABLAS 18 A 23)
-- =============================================================================

-- -----------------------------------------------------------------------------
-- TABLA 18: ITINERARIOS (RI-07, RI-11)
-- Constraints: pk_itinerarios (PK), fk_turist_agen (FK), fk_ciu_pais (FK),
--              chk_stadia_dias (CHECK - RI-07), chk_secuencia (CHECK - RI-07),
--              unq_seq_itinerario (UNIQUE - RI-11)
-- -----------------------------------------------------------------------------

-- CP-66 | Tabla: ITINERARIOS | Constraint: pk_itinerarios (PK)
-- Resultado esperado: ORA-00001 (ciudad (8, 8) ya está en el paquete (1, 1); secuencia = 2 está libre)
insert into ITINERARIOS (id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias)
values (1, 1, 8, 8, 2, 3);
rollback;

-- CP-67 | Tabla: ITINERARIOS | Constraint: fk_turist_agen (FK)
-- Resultado esperado: ORA-02291 (paquete (99, 1) no existe)
insert into ITINERARIOS (id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias)
values (99, 1, 2, 2, 1, 3);
rollback;

-- CP-68 | Tabla: ITINERARIOS | Constraint: fk_ciu_pais (FK)
-- Resultado esperado: ORA-02291 (ciudad (99, 1) no existe)
insert into ITINERARIOS (id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias)
values (1, 1, 99, 1, 2, 3);
rollback;

-- CP-69 | Tabla: ITINERARIOS | Regla: RI-07 | Constraint: chk_stadia_dias (CHECK)
-- Resultado esperado: ORA-02290 (estadia_dias <= 0)
insert into ITINERARIOS (id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias)
values (1, 1, 2, 2, 2, 0);
rollback;

-- CP-70 | Tabla: ITINERARIOS | Regla: RI-07 | Constraint: chk_secuencia (CHECK)
-- Resultado esperado: ORA-02290 (secuencia < 1)
insert into ITINERARIOS (id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias)
values (1, 1, 2, 2, 0, 3);
rollback;

-- CP-71 | Tabla: ITINERARIOS | Regla: RI-11 | Constraint: unq_seq_itinerario (UNIQUE)
-- Resultado esperado: ORA-00001 (paquete (1, 1) ya tiene una ciudad en secuencia = 1)
insert into ITINERARIOS (id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias)
values (1, 1, 2, 2, 1, 3);
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 19: REG_AGENCIAS (RI-04)
-- Constraints: pk_reg_agencias (PK), UNIQUE (nro_cliente - RI-04),
--              fk_agen_viajes (FK), fk_cliente (FK)
-- -----------------------------------------------------------------------------

-- CP-72 | Tabla: REG_AGENCIAS | Regla: RI-04 | Constraint: pk_reg_agencias (PK)
-- Resultado esperado: ORA-00001 (cliente 1 ya está registrado en agencia 1)
insert into REG_AGENCIAS (id_agen_viajes, id_cliente, fecha_registro, nro_cliente)
values (1, 1, date '2025-01-01', 99);
rollback;

-- CP-73 | Tabla: REG_AGENCIAS | Regla: RI-04 | Constraint: UNIQUE (nro_cliente)
-- Resultado esperado: ORA-00001 (nro_cliente = 11 ya está asignado a otro registro)
insert into REG_AGENCIAS (id_agen_viajes, id_cliente, fecha_registro, nro_cliente)
values (1, 2, date '2025-01-01', 11);
rollback;

-- CP-74 | Tabla: REG_AGENCIAS | Constraint: fk_agen_viajes (FK)
-- Resultado esperado: ORA-02291 (agencia 99 no existe)
insert into REG_AGENCIAS (id_agen_viajes, id_cliente, fecha_registro, nro_cliente)
values (99, 1, date '2025-01-01', 98);
rollback;

-- CP-75 | Tabla: REG_AGENCIAS | Constraint: fk_cliente (FK)
-- Resultado esperado: ORA-02291 (cliente 99 no existe)
insert into REG_AGENCIAS (id_agen_viajes, id_cliente, fecha_registro, nro_cliente)
values (1, 99, date '2025-01-01', 97);
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 20: REG_PASAJEROS (RI-04)
-- Constraints: pk_reg_pasajero (PK), UNIQUE (nro_viajero - RI-04),
--              fk_agen_viaje (FK), fk_vjro (FK)
-- -----------------------------------------------------------------------------

-- CP-76 | Tabla: REG_PASAJEROS | Regla: RI-04 | Constraint: pk_reg_pasajero (PK)
-- Resultado esperado: ORA-00001 (viajero 1 ya está registrado en agencia 1)
insert into REG_PASAJEROS (id_agen_viaje, id_viajero, fecha_registro, nro_viajero)
values (1, 1, date '2025-01-01', 99);
rollback;

-- CP-77 | Tabla: REG_PASAJEROS | Regla: RI-04 | Constraint: UNIQUE (nro_viajero)
-- Resultado esperado: ORA-00001 (nro_viajero = 21 ya está asignado a otro registro)
insert into REG_PASAJEROS (id_agen_viaje, id_viajero, fecha_registro, nro_viajero)
values (1, 2, date '2025-01-01', 21);
rollback;

-- CP-78 | Tabla: REG_PASAJEROS | Constraint: fk_agen_viaje (FK)
-- Resultado esperado: ORA-02291 (agencia 99 no existe)
insert into REG_PASAJEROS (id_agen_viaje, id_viajero, fecha_registro, nro_viajero)
values (99, 1, date '2025-01-01', 98);
rollback;

-- CP-79 | Tabla: REG_PASAJEROS | Constraint: fk_vjro (FK)
-- Resultado esperado: ORA-02291 (viajero 99 no existe)
insert into REG_PASAJEROS (id_agen_viaje, id_viajero, fecha_registro, nro_viajero)
values (1, 99, date '2025-01-01', 97);
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 21: PAQUETE_CONTRATOS (RI-03, RI-07, RI-12)
-- Constraints: pk_paq_contr (PK), UNIQUE (nro_factura - RI-12),
--              NOT NULL (fecha_aprob/nro_factura - RI-03, fecha_salida),
--              fk_paq_turist_agen_vj (FK), chk_paq_cost_total (CHECK - RI-07),
--              chk_fechas_paq_cont (CHECK - RI-12)
-- -----------------------------------------------------------------------------

-- CP-80 | Tabla: PAQUETE_CONTRATOS | Constraint: pk_paq_contr (PK)
-- Resultado esperado: ORA-00001 ((1, 1, 1) ya existe)
insert into PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
values (1, 1, 1, date '2025-02-01', date '2025-01-15', 1500.00, 99, 11, 1, date '2025-03-01');
rollback;

-- CP-81 | Tabla: PAQUETE_CONTRATOS | Regla: RI-12 | Constraint: UNIQUE (nro_factura)
-- Resultado esperado: ORA-00001 (nro_factura = 51 ya existe)
insert into PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
values (99, 1, 1, date '2025-02-01', date '2025-01-15', 1500.00, 51, 11, 1, date '2025-03-01');
rollback;

-- CP-82 | Tabla: PAQUETE_CONTRATOS | Regla: RI-03 | Constraint: NOT NULL en fecha_aprob
-- Resultado esperado: ORA-01400 (no se permite registrar contratos sin aprobar)
insert into PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
values (98, 1, 1, null, date '2025-01-15', 1500.00, 98, 11, 1, date '2025-03-01');
rollback;

-- CP-83 | Tabla: PAQUETE_CONTRATOS | Regla: RI-03 | Constraint: NOT NULL en nro_factura
-- Resultado esperado: ORA-01400 (no se permite registrar contratos sin factura)
insert into PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
values (97, 1, 1, date '2025-02-01', date '2025-01-15', 1500.00, null, 11, 1, date '2025-03-01');
rollback;

-- CP-84 | Tabla: PAQUETE_CONTRATOS | Constraint: fk_paq_turist_agen_vj (FK)
-- Resultado esperado: ORA-02291 (paquete (99, 1) no existe)
insert into PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
values (96, 99, 1, date '2025-02-01', date '2025-01-15', 1500.00, 96, 11, 1, date '2025-03-01');
rollback;

-- CP-85 | Tabla: PAQUETE_CONTRATOS | Regla: RI-07 | Constraint: chk_paq_cost_total (CHECK)
-- Resultado esperado: ORA-02290 (cost_total <= 0)
insert into PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
values (95, 1, 1, date '2025-02-01', date '2025-01-15', 0, 95, 11, 1, date '2025-03-01');
rollback;

-- CP-86 | Tabla: PAQUETE_CONTRATOS | Regla: RI-12 | Constraint: chk_fechas_paq_cont (CHECK)
-- Resultado esperado: ORA-02290 (fecha_emision posterior a fecha_aprob)
insert into PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
values (94, 1, 1, date '2025-01-10', date '2025-01-20', 1500.00, 94, 11, 1, date '2025-03-01');
rollback;

-- CP-87 | Tabla: PAQUETE_CONTRATOS | Regla: RI-12 | Constraint: chk_fechas_paq_cont (CHECK)
-- Resultado esperado: ORA-02290 (fecha_aprob posterior a fecha_salida)
insert into PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
values (93, 1, 1, date '2025-04-01', date '2025-01-15', 1500.00, 93, 11, 1, date '2025-03-01');
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 22: DET_PASAJEROS
-- Constraints: pk_det_pasajero (PK), fk_viajro (FK),
--              fk_contr_turst_agen_vjes (FK)
-- -----------------------------------------------------------------------------

-- CP-88 | Tabla: DET_PASAJEROS | Constraint: pk_det_pasajero (PK)
-- Resultado esperado: ORA-00001 (viajero 1 ya está asociado al contrato (1, 1, 1))
insert into DET_PASAJEROS (id_vjro, id_pqte_contr, id_pqte_turist, id_agen_vje)
values (1, 1, 1, 1);
rollback;

-- CP-89 | Tabla: DET_PASAJEROS | Constraint: fk_viajro (FK)
-- Resultado esperado: ORA-02291 (viajero 99 no existe)
insert into DET_PASAJEROS (id_vjro, id_pqte_contr, id_pqte_turist, id_agen_vje)
values (99, 1, 1, 1);
rollback;

-- CP-90 | Tabla: DET_PASAJEROS | Constraint: fk_contr_turst_agen_vjes (FK)
-- Resultado esperado: ORA-02291 (contrato (99, 1, 1) no existe)
insert into DET_PASAJEROS (id_vjro, id_pqte_contr, id_pqte_turist, id_agen_vje)
values (1, 99, 1, 1);
rollback;


-- -----------------------------------------------------------------------------
-- TABLA 23: VALORACION_VIAJES (RI-03)
-- Constraints: pk_val_vjes (PK), fk_paque_contr (FK - RI-03), fk_pais_ciu (FK)
-- -----------------------------------------------------------------------------

-- CP-91 | Tabla: VALORACION_VIAJES | Constraint: pk_val_vjes (PK)
-- Resultado esperado: ORA-00001 (el contrato (1, 1, 1) ya valoró la ciudad (8, 8))
insert into VALORACION_VIAJES (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor)
values (1, 1, 1, 8, 8, 10);
rollback;

-- CP-92 | Tabla: VALORACION_VIAJES | Regla: RI-03 | Constraint: fk_paque_contr (FK)
-- Resultado esperado: ORA-02291 (no se puede valorar un contrato inexistente / no aprobado)
insert into VALORACION_VIAJES (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor)
values (99, 1, 1, 8, 8, 9);
rollback;

-- CP-93 | Tabla: VALORACION_VIAJES | Constraint: fk_pais_ciu (FK)
-- Resultado esperado: ORA-02291 (ciudad (99, 1) no existe)
insert into VALORACION_VIAJES (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor)
values (1, 1, 1, 99, 1, 9);
rollback;
