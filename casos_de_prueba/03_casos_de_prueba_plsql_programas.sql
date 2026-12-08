-- =============================================================================
-- PROYECTO DE BASE DE DATOS (SBD1) - GRUPO 7
-- CASOS DE PRUEBA 03: VALIDACIÓN DE PROCEDIMIENTOS, FUNCIONES Y TRIGGERS (PL/SQL)
-- Motor: Oracle Database 21c Express Edition (XE) — XEPDB1
-- Prerrequisitos:
--   1. scripts/01_ddl_estructura.sql
--   2. scripts/02_dml_inserts.sql (10 registros base por tabla)
--   3. scripts/03_plsql_programas_triggers.sql
--
-- Descripción:
--   Archivo independiente a los casos de prueba de constraints DDL
--   (01_casos_de_prueba_ddl_dml.sql). Contiene 48 casos de prueba (6 por cada
--   objeto PL/SQL implementado: positivos, negativos y borde) sin salidas
--   artificiales en consola (sin DBMS_OUTPUT):
--     - Los casos POSITIVOS ejecutan limpiamente (o devuelven el resultado en
--       grilla mediante SELECT en el caso de funciones) seguidos de ROLLBACK.
--     - Los casos NEGATIVOS disparan directamente el error puro del catálogo
--       de errores de Oracle / aplicación (ORA-20001..ORA-20012, ORA-00001,
--       ORA-02291) seguidos de ROLLBACK.
--
-- =============================================================================
-- CATÁLOGO DE ERRORES DE APLICACIÓN Y ORACLE CUBIERTOS
-- =============================================================================
--   ORA-20001 -> RI-11: Días de estadía NULL o <= 0
--   ORA-20002 -> RI-11: Paquete turístico inexistente
--   ORA-20003 -> RI-11: Sumatoria de días supera duracion_total_dias del paquete
--   ORA-20004 -> RI-13: Registro de cliente inexistente o de otra agencia
--   ORA-20005 -> RI-13: Asesor inexistente, de otra agencia o no vigente
--   ORA-20006 -> RI-17: Paquete-contrato destino inexistente
--   ORA-20007 -> RI-17: Solapamiento de ventana de viaje para el mismo viajero
--   ORA-20008 -> RI-01: Fecha de salida anterior a SYSDATE
--   ORA-20009 -> RI-01: Fecha de salida fuera del año en curso
--   ORA-20010 -> RI-01: Fecha de salida no registrada en CALENDARIO_ANUAL
--   ORA-20011 -> RI-01: Paquete sin tarifa vigente (fecha_fin IS NULL)
--   ORA-20012 -> RI-07/RI-08/RI-12: Error al registrar paquete-contrato
--                (costo <= 0, fecha_aprob < fecha_emision o factura/presupuesto duplicado)
--   ORA-00001 -> Violación de PRIMARY KEY / UNIQUE
--   ORA-02291 -> Violación de FOREIGN KEY (clave padre no encontrada)
--
-- =============================================================================
-- ÍNDICE Y MATRIZ DE COBERTURA (8 OBJETOS PL/SQL • 48 CASOS DE PRUEBA)
-- =============================================================================
-- SECCIÓN 1: PROCEDIMIENTOS ALMACENADOS (6 objetos • 36 casos)
--   1.1. sp_ri11_registrar_itinerario  (RI-11 — Onassis) : CP-RI11-01   .. CP-RI11-06
--   1.2. sp_ri13_val_contrato_agencia  (RI-13 — Onassis) : CP-RI13-01   .. CP-RI13-06
--   1.3. sp_registrar_paquete_contrato (RI-13 — Onassis) : CP-REGCON-01 .. CP-REGCON-06
--   1.4. sp_ri17_registrar_pasajero    (RI-17 — Onassis) : CP-RI17-01   .. CP-RI17-06
--   1.5. sp_ri09_registrar_precio      (RI-09 — Cristian): CP-RI09-01   .. CP-RI09-06
--   1.6. sp_ri01_val_salida_contrato   (RI-01 — Cristian): CP-RI01-01   .. CP-RI01-06
--
-- SECCIÓN 2: FUNCIONES ALMACENADAS (2 objetos • 12 casos)
--   2.1. fn_calcular_edad_viajero      (Edad  — Onassis) : CP-FNEDAD-01 .. CP-FNEDAD-06
--   2.2. fn_ri02_convertir_usd_eur     (RI-02 — Cristian): CP-RI02-01   .. CP-RI02-06
--
-- SECCIÓN 3: TRIGGERS DML (Verificación arquitectónica)
--   Por decisión de diseño del proyecto no se implementan triggers DML sobre
--   tablas de Entrada (E) ni Salida (S); todas las reglas dinámicas residen en
--   los procedimientos y funciones anteriores.
-- =============================================================================


-- =============================================================================
-- SECCIÓN 1: PROCEDIMIENTOS ALMACENADOS
-- =============================================================================


-- #############################################################################
-- 1.1. PROCEDIMIENTO: sp_ri11_registrar_itinerario (Regla RI-11 — Onassis)
-- #############################################################################

-- CP-RI11-01 | Objeto: sp_ri11_registrar_itinerario | Tipo: POSITIVO
-- Regla     : RI-11
-- Objetivo  : Registrar una parada válida dentro del límite de días del paquete.
-- Entrada   : Paquete temporal (90, 1) de 7 días; parada #1 Caracas (4 días).
-- Esperado  : Ejecución exitosa (1 fila insertada en ITINERARIOS) + ROLLBACK.
begin
    insert into PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
    values (90, 1, 'Paquete Test RI-11', 'Paquete temporal para prueba unitaria', 4, 7);

    sp_ri11_registrar_itinerario(
        p_id_paq_turist     => 90,
        p_id_agencia_viajes => 1,
        p_id_ciudad         => 1,
        p_id_pais           => 1,
        p_secuencia         => 1,
        p_estadia_dias      => 4
    );
end;
/
rollback;

-- CP-RI11-02 | Objeto: sp_ri11_registrar_itinerario | Tipo: POSITIVO (BORDE EXACTO)
-- Regla     : RI-11
-- Objetivo  : Registrar dos paradas cuya sumatoria iguale exactamente duracion_total_dias (4 + 3 = 7).
-- Entrada   : Paquete temporal (90, 1) de 7 días; parada #1 (4d) y parada #2 (3d).
-- Esperado  : Ejecución exitosa (2 filas insertadas, suma = 7/7) + ROLLBACK.
begin
    insert into PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
    values (90, 1, 'Paquete Test RI-11 Borde', 'Paquete temporal para prueba limite exacto', 4, 7);

    sp_ri11_registrar_itinerario(90, 1, 1, 1, 1, 4);
    sp_ri11_registrar_itinerario(90, 1, 2, 2, 2, 3);
end;
/
rollback;

-- CP-RI11-03 | Objeto: sp_ri11_registrar_itinerario | Tipo: NEGATIVO
-- Regla     : RI-11
-- Objetivo  : Rechazar estadía igual a 0 días.
-- Entrada   : Paquete (1, 1), p_estadia_dias => 0.
-- Esperado  : ORA-20001 (RI-11: Los dias de estadia no pueden ser null y deben ser mayores a 0).
begin
    sp_ri11_registrar_itinerario(1, 1, 2, 2, 2, 0);
end;
/
rollback;

-- CP-RI11-04 | Objeto: sp_ri11_registrar_itinerario | Tipo: NEGATIVO
-- Regla     : RI-11
-- Objetivo  : Rechazar estadía NULL.
-- Entrada   : Paquete (1, 1), p_estadia_dias => NULL.
-- Esperado  : ORA-20001 (RI-11: Los dias de estadia no pueden ser null y deben ser mayores a 0).
begin
    sp_ri11_registrar_itinerario(1, 1, 2, 2, 2, null);
end;
/
rollback;

-- CP-RI11-05 | Objeto: sp_ri11_registrar_itinerario | Tipo: NEGATIVO
-- Regla     : RI-11
-- Objetivo  : Rechazar registro de itinerario sobre un paquete inexistente.
-- Entrada   : Paquete inexistente (99, 1), estadía 2 días.
-- Esperado  : ORA-20002 (RI-11: El paquete turistico(99, agencia 1) no existe.).
begin
    sp_ri11_registrar_itinerario(99, 1, 1, 1, 1, 2);
end;
/
rollback;

-- CP-RI11-06 | Objeto: sp_ri11_registrar_itinerario | Tipo: NEGATIVO
-- Regla     : RI-11
-- Objetivo  : Rechazar parada cuya sumatoria exceda la duración total del paquete.
-- Entrada   : Paquete (2, 2) ya tiene 5/5 días acumulados; intentar agregar 1 día.
-- Esperado  : ORA-20003 (RI-11: La sumatoria de dias (6) supera la duracion total del paquete (5 dias)...).
begin
    sp_ri11_registrar_itinerario(2, 2, 2, 2, 3, 1);
end;
/
rollback;


-- #############################################################################
-- 1.2. PROCEDIMIENTO: sp_ri13_val_contrato_agencia (Regla RI-13 — Onassis)
-- #############################################################################

-- CP-RI13-01 | Objeto: sp_ri13_val_contrato_agencia | Tipo: POSITIVO
-- Regla     : RI-13
-- Objetivo  : Validar cliente y asesor activos pertenecientes a la misma agencia.
-- Entrada   : Agencia 4, cliente 14, asesor 4 (vigente), fecha actual.
-- Esperado  : Ejecución exitosa sin error.
begin
    sp_ri13_val_contrato_agencia(
        p_id_agencia_viajes => 4,
        p_nro_reg_client    => 14,
        p_id_asesor         => 4,
        p_fecha_emision     => trunc(sysdate)
    );
end;
/

-- CP-RI13-02 | Objeto: sp_ri13_val_contrato_agencia | Tipo: POSITIVO (SIN ASESOR)
-- Regla     : RI-13
-- Objetivo  : Validar contrato sin asesor asignado (p_id_asesor IS NULL).
-- Entrada   : Agencia 1, cliente 11, asesor NULL, fecha actual.
-- Esperado  : Ejecución exitosa sin error.
begin
    sp_ri13_val_contrato_agencia(
        p_id_agencia_viajes => 1,
        p_nro_reg_client    => 11,
        p_id_asesor         => null,
        p_fecha_emision     => trunc(sysdate)
    );
end;
/

-- CP-RI13-03 | Objeto: sp_ri13_val_contrato_agencia | Tipo: POSITIVO (VENTANA HISTÓRICA)
-- Regla     : RI-13
-- Objetivo  : Validar asesor finalizado cuando fecha_emision cae dentro de [fecha_inicio, fecha_fin].
-- Entrada   : Agencia 1, cliente 11, asesor 1 (vigente 01/01/2023..01/01/2024), fecha 15/06/2023.
-- Esperado  : Ejecución exitosa sin error.
begin
    sp_ri13_val_contrato_agencia(
        p_id_agencia_viajes => 1,
        p_nro_reg_client    => 11,
        p_id_asesor         => 1,
        p_fecha_emision     => date '2023-06-15'
    );
end;
/

-- CP-RI13-04 | Objeto: sp_ri13_val_contrato_agencia | Tipo: NEGATIVO
-- Regla     : RI-13
-- Objetivo  : Rechazar cliente registrado en una agencia distinta a la del contrato.
-- Entrada   : Agencia 4, cliente 11 (pertenece a agencia 1), asesor 4.
-- Esperado  : ORA-20004 (RI-13: El registro de cliente (11) no existe o no pertenece a la agencia 4.).
begin
    sp_ri13_val_contrato_agencia(
        p_id_agencia_viajes => 4,
        p_nro_reg_client    => 11,
        p_id_asesor         => 4,
        p_fecha_emision     => trunc(sysdate)
    );
end;
/

-- CP-RI13-05 | Objeto: sp_ri13_val_contrato_agencia | Tipo: NEGATIVO
-- Regla     : RI-13
-- Objetivo  : Rechazar asesor que pertenece a otra agencia.
-- Entrada   : Agencia 4, cliente 14, asesor 5 (pertenece a agencia 5).
-- Esperado  : ORA-20005 (RI-13: El asesor (5) no pertenece o no esta vigente en la agencia 4...).
begin
    sp_ri13_val_contrato_agencia(
        p_id_agencia_viajes => 4,
        p_nro_reg_client    => 14,
        p_id_asesor         => 5,
        p_fecha_emision     => trunc(sysdate)
    );
end;
/

-- CP-RI13-06 | Objeto: sp_ri13_val_contrato_agencia | Tipo: NEGATIVO
-- Regla     : RI-13
-- Objetivo  : Rechazar asesor cuya vigencia ya finalizó antes de fecha_emision.
-- Entrada   : Agencia 1, cliente 11, asesor 1 (fecha_fin = 01/01/2024), fecha 01/06/2026.
-- Esperado  : ORA-20005 (RI-13: El asesor (1) no pertenece o no esta vigente en la agencia 1...).
begin
    sp_ri13_val_contrato_agencia(
        p_id_agencia_viajes => 1,
        p_nro_reg_client    => 11,
        p_id_asesor         => 1,
        p_fecha_emision     => date '2026-06-01'
    );
end;
/


-- #############################################################################
-- 1.3. PROCEDIMIENTO: sp_registrar_paquete_contrato (RI-13 / Contratos — Onassis)
-- #############################################################################

-- CP-REGCON-01 | Objeto: sp_registrar_paquete_contrato | Tipo: POSITIVO
-- Regla     : RI-13 / Inserción de contrato con asesor activo
-- Objetivo  : Registrar contrato válido con presupuesto explícito y asesor activo.
-- Entrada   : Paquete (4, 4), costo 2200, factura 81, cliente 14, asesor 4, presupuesto 81.
-- Esperado  : Ejecución exitosa (1 fila insertada en PAQUETE_CONTRATOS) + ROLLBACK.
begin
    sp_registrar_paquete_contrato(
        p_id_paq_turist     => 4,
        p_id_agencia_viajes => 4,
        p_cost_total        => 2200.00,
        p_nro_factura       => 81,
        p_nro_reg_client    => 14,
        p_fecha_salida      => date '2026-12-20',
        p_id_asesor         => 4,
        p_fecha_emision     => trunc(sysdate),
        p_fecha_aprob       => trunc(sysdate),
        p_nro_presupuesto   => 81
    );
end;
/
rollback;

-- CP-REGCON-02 | Objeto: sp_registrar_paquete_contrato | Tipo: POSITIVO (SIN ASESOR)
-- Regla     : RI-13 / Contrato sin asesor (p_id_asesor => NULL)
-- Objetivo  : Registrar contrato válido sin asesor asignado.
-- Entrada   : Paquete (6, 6), costo 3000, factura 82, cliente 16, asesor NULL, presupuesto 82.
-- Esperado  : Ejecución exitosa (1 fila insertada con id_asesor NULL) + ROLLBACK.
begin
    sp_registrar_paquete_contrato(
        p_id_paq_turist     => 6,
        p_id_agencia_viajes => 6,
        p_cost_total        => 3000.00,
        p_nro_factura       => 82,
        p_nro_reg_client    => 16,
        p_fecha_salida      => date '2026-12-18',
        p_id_asesor         => null,
        p_fecha_emision     => trunc(sysdate),
        p_fecha_aprob       => trunc(sysdate),
        p_nro_presupuesto   => 82
    );
end;
/
rollback;

-- CP-REGCON-03 | Objeto: sp_registrar_paquete_contrato | Tipo: NEGATIVO
-- Regla     : RI-13
-- Objetivo  : Rechazar registro cuando el cliente no pertenece a la agencia del paquete.
-- Entrada   : Paquete (4, 4), cliente 11 (agencia 1), asesor 4, factura 83, presupuesto 83.
-- Esperado  : ORA-20004 (RI-13: El registro de cliente (11) no existe o no pertenece a la agencia 4.).
begin
    sp_registrar_paquete_contrato(
        p_id_paq_turist     => 4,
        p_id_agencia_viajes => 4,
        p_cost_total        => 2200.00,
        p_nro_factura       => 83,
        p_nro_reg_client    => 11,
        p_fecha_salida      => date '2026-12-20',
        p_id_asesor         => 4,
        p_nro_presupuesto   => 83
    );
end;
/
rollback;

-- CP-REGCON-04 | Objeto: sp_registrar_paquete_contrato | Tipo: NEGATIVO
-- Regla     : RI-13
-- Objetivo  : Rechazar registro con asesor finalizado en la fecha de emisión.
-- Entrada   : Paquete (1, 1), cliente 11, asesor 1 (fin 01/01/2024), emisión 01/05/2026.
-- Esperado  : ORA-20005 (RI-13: El asesor (1) no pertenece o no esta vigente en la agencia 1...).
begin
    sp_registrar_paquete_contrato(
        p_id_paq_turist     => 1,
        p_id_agencia_viajes => 1,
        p_cost_total        => 1500.00,
        p_nro_factura       => 84,
        p_nro_reg_client    => 11,
        p_fecha_salida      => date '2026-12-20',
        p_id_asesor         => 1,
        p_fecha_emision     => date '2026-05-01',
        p_fecha_aprob       => date '2026-05-01',
        p_nro_presupuesto   => 84
    );
end;
/
rollback;

-- CP-REGCON-05 | Objeto: sp_registrar_paquete_contrato | Tipo: NEGATIVO
-- Regla     : RI-12 (Unicidad de nro_factura / presupuesto en PAQUETE_CONTRATOS)
-- Objetivo  : Rechazar registro con número de factura ya utilizado (54).
-- Entrada   : Paquete (4, 4), cliente 14, asesor 4, p_nro_factura => 54, presupuesto 85.
-- Esperado  : ORA-20012 (RI-12: Error al registrar el paquete contrato: el numero de factura (54)...).
begin
    sp_registrar_paquete_contrato(
        p_id_paq_turist     => 4,
        p_id_agencia_viajes => 4,
        p_cost_total        => 2200.00,
        p_nro_factura       => 54,
        p_nro_reg_client    => 14,
        p_fecha_salida      => date '2026-12-20',
        p_id_asesor         => 4,
        p_nro_presupuesto   => 85
    );
end;
/
rollback;

-- CP-REGCON-06 | Objeto: sp_registrar_paquete_contrato | Tipo: NEGATIVO
-- Regla     : RI-07 / RI-12 (Costo total > 0)
-- Objetivo  : Rechazar registro con costo total negativo.
-- Entrada   : Paquete (4, 4), cliente 14, asesor 4, p_cost_total => -100, presupuesto 86.
-- Esperado  : ORA-20012 (RI-07/RI-12: Error al registrar el paquete contrato: el costo total debe ser mayor a 0.).
begin
    sp_registrar_paquete_contrato(
        p_id_paq_turist     => 4,
        p_id_agencia_viajes => 4,
        p_cost_total        => -100.00,
        p_nro_factura       => 86,
        p_nro_reg_client    => 14,
        p_fecha_salida      => date '2026-12-20',
        p_id_asesor         => 4,
        p_nro_presupuesto   => 86
    );
end;
/
rollback;


-- #############################################################################
-- 1.4. PROCEDIMIENTO: sp_ri17_registrar_pasajero (Regla RI-17 — Onassis)
-- #############################################################################

-- CP-RI17-01 | Objeto: sp_ri17_registrar_pasajero | Tipo: POSITIVO
-- Regla     : RI-17
-- Objetivo  : Registrar viajero en un segundo contrato sin solapamiento de fechas.
-- Entrada   : Viajero 1 (contrato 1: 15/01..22/01/2024) en contrato 6 (18/12..24/12/2026).
-- Esperado  : Ejecución exitosa (1 fila insertada en DET_PASAJEROS) + ROLLBACK.
begin
    sp_ri17_registrar_pasajero(
        p_id_vjro        => 1,
        p_id_pqte_contr  => 6,
        p_id_pqte_turist => 6,
        p_id_agen_vje    => 6
    );
end;
/
rollback;

-- CP-RI17-02 | Objeto: sp_ri17_registrar_pasajero | Tipo: POSITIVO (BORDE ADYACENTE)
-- Regla     : RI-17
-- Objetivo  : Permitir registro en contrato que inicia 1 día después del retorno previo.
-- Entrada   : Contrato temporal 91 saliendo 23/01/2024 (contrato 1 termina 22/01/2024).
-- Esperado  : Ejecución exitosa (sin solapamiento) + ROLLBACK.
begin
    insert into PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
    values (91, 2, 2, date '2024-01-10', date '2024-01-10', 2000, 91, 12, null, date '2024-01-23');

    sp_ri17_registrar_pasajero(1, 91, 2, 2);
end;
/
rollback;

-- CP-RI17-03 | Objeto: sp_ri17_registrar_pasajero | Tipo: NEGATIVO
-- Regla     : RI-17
-- Objetivo  : Rechazar registro de pasajero en un contrato inexistente.
-- Entrada   : Viajero 1, contrato inexistente (99, 1, 1).
-- Esperado  : ORA-20006 (RI-17: El paquete contrato (99, paquete 1, agencia 1) no existe.).
begin
    sp_ri17_registrar_pasajero(1, 99, 1, 1);
end;
/
rollback;

-- CP-RI17-04 | Objeto: sp_ri17_registrar_pasajero | Tipo: NEGATIVO
-- Regla     : RI-17
-- Objetivo  : Rechazar solapamiento parcial de fechas para el mismo viajero.
-- Entrada   : Contrato temporal 92 (18/01..23/01/2024) solapa con contrato 1 (15/01..22/01/2024).
-- Esperado  : ORA-20007 (RI-17: El viajero (1) ya posee otro contrato que se solapa...).
begin
    insert into PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
    values (92, 2, 2, date '2024-01-10', date '2024-01-10', 2000, 92, 12, null, date '2024-01-18');

    sp_ri17_registrar_pasajero(1, 92, 2, 2);
end;
/
rollback;

-- CP-RI17-05 | Objeto: sp_ri17_registrar_pasajero | Tipo: NEGATIVO (BORDE DÍA LÍMITE)
-- Regla     : RI-17
-- Objetivo  : Rechazar solapamiento cuando inicia exactamente el día de retorno del viaje previo.
-- Entrada   : Contrato temporal 93 saliendo 22/01/2024 (día de retorno del contrato 1).
-- Esperado  : ORA-20007 (RI-17: El viajero (1) ya posee otro contrato que se solapa...).
begin
    insert into PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
    values (93, 2, 2, date '2024-01-10', date '2024-01-10', 2000, 93, 12, null, date '2024-01-22');

    sp_ri17_registrar_pasajero(1, 93, 2, 2);
end;
/
rollback;

-- CP-RI17-06 | Objeto: sp_ri17_registrar_pasajero | Tipo: NEGATIVO
-- Regla     : PK compuesta DET_PASAJEROS
-- Objetivo  : Rechazar inserción duplicada del mismo viajero en el mismo contrato.
-- Entrada   : Viajero 1 en contrato (1, 1, 1) ya existente.
-- Esperado  : ORA-00001 (violación de PK en DET_PASAJEROS).
begin
    sp_ri17_registrar_pasajero(1, 1, 1, 1);
end;
/
rollback;


-- #############################################################################
-- 1.5. PROCEDIMIENTO: sp_ri09_registrar_precio (Regla RI-09 — Cristian)
-- #############################################################################
-- Nota: sp_ri09_registrar_precio devuelve su diagnóstico en el parámetro OUT
-- p_resultado ('ok: ...' o 'error: ...') sin código numérico en catálogo. En
-- estos casos de prueba se propaga el texto retornado con -20099 (uso interno
-- del script de pruebas) para visualizar el error directamente sin DBMS_OUTPUT.
-- #############################################################################

-- CP-RI09-01 | Objeto: sp_ri09_registrar_precio | Tipo: POSITIVO
-- Regla     : RI-09 (Cierre lógico automático de tarifa activa anterior)
-- Objetivo  : Registrar nueva tarifa activa (01/01/2026) en paquete (2, 2), cerrando
--             automáticamente la tarifa previa (01/01/2023) con fecha_fin = 31/12/2025.
-- Entrada   : Paquete (2, 2), inicio 01/01/2026, fin NULL, costo 235.00.
-- Esperado  : Ejecución exitosa sin error + verificación en HIST_PRECIOS + ROLLBACK.
declare
    v_res varchar2(400);
begin
    sp_ri09_registrar_precio(2, 2, date '2026-01-01', null, 235.00, v_res);
    if lower(v_res) like 'error%' then
        raise_application_error(-20099, v_res);
    end if;
end;
/
rollback;

-- CP-RI09-02 | Objeto: sp_ri09_registrar_precio | Tipo: POSITIVO
-- Regla     : RI-09 (Tarifa histórica cerrada consecutiva sin solapamiento)
-- Objetivo  : Registrar período cerrado 2024 en paquete (1, 1) (existente: 2023).
-- Entrada   : Paquete (1, 1), inicio 01/01/2024, fin 31/12/2024, costo 165.00.
-- Esperado  : Ejecución exitosa sin error + ROLLBACK.
declare
    v_res varchar2(400);
begin
    sp_ri09_registrar_precio(1, 1, date '2024-01-01', date '2024-12-31', 165.00, v_res);
    if lower(v_res) like 'error%' then
        raise_application_error(-20099, v_res);
    end if;
end;
/
rollback;

-- CP-RI09-03 | Objeto: sp_ri09_registrar_precio | Tipo: NEGATIVO
-- Regla     : RI-09 / RI-07
-- Objetivo  : Rechazar costo diario menor o igual a 0.
-- Entrada   : Paquete (1, 1), inicio 01/01/2025, fin NULL, costo 0.
-- Esperado  : ORA-20099 (error: el costo base por dia debe ser mayor a 0.).
declare
    v_res varchar2(400);
begin
    sp_ri09_registrar_precio(1, 1, date '2025-01-01', null, 0, v_res);
    if lower(v_res) like 'error%' then
        raise_application_error(-20099, v_res);
    end if;
end;
/
rollback;

-- CP-RI09-04 | Objeto: sp_ri09_registrar_precio | Tipo: NEGATIVO
-- Regla     : RI-09 / RI-08
-- Objetivo  : Rechazar intervalo donde fecha_fin <= fecha_inicio.
-- Entrada   : Paquete (1, 1), inicio 01/06/2025, fin 01/06/2025, costo 170.00.
-- Esperado  : ORA-20099 (error: la fecha de fin debe ser mayor a la fecha de inicio.).
declare
    v_res varchar2(400);
begin
    sp_ri09_registrar_precio(1, 1, date '2025-06-01', date '2025-06-01', 170.00, v_res);
    if lower(v_res) like 'error%' then
        raise_application_error(-20099, v_res);
    end if;
end;
/
rollback;

-- CP-RI09-05 | Objeto: sp_ri09_registrar_precio | Tipo: NEGATIVO
-- Regla     : RI-09 (No solapamiento de tarifas históricas)
-- Objetivo  : Rechazar período que se solapa con tarifa cerrada existente (2023 en paq. 1).
-- Entrada   : Paquete (1, 1), inicio 01/06/2023, fin 01/06/2024, costo 160.00.
-- Esperado  : ORA-20099 (error: el nuevo periodo de tarifa se solapa con un periodo existente...).
declare
    v_res varchar2(400);
begin
    sp_ri09_registrar_precio(1, 1, date '2023-06-01', date '2024-06-01', 160.00, v_res);
    if lower(v_res) like 'error%' then
        raise_application_error(-20099, v_res);
    end if;
end;
/
rollback;

-- CP-RI09-06 | Objeto: sp_ri09_registrar_precio | Tipo: NEGATIVO
-- Regla     : Integridad referencial (FK hacia PAQUETE_TURISTICO)
-- Objetivo  : Verificar rechazo cuando el paquete turístico padre no existe.
-- Entrada   : Paquete inexistente (99, 99), inicio 01/01/2026, fin NULL, costo 180.00.
-- Esperado  : ORA-20099 (error inesperado: ORA-02291: integrity constraint ...FK_HIST_PAQUETE violated).
declare
    v_res varchar2(400);
begin
    sp_ri09_registrar_precio(99, 99, date '2026-01-01', null, 180.00, v_res);
    if lower(v_res) like 'error%' then
        raise_application_error(-20099, v_res);
    end if;
end;
/
rollback;


-- #############################################################################
-- 1.6. PROCEDIMIENTO: sp_ri01_val_salida_contrato (Regla RI-01 — Cristian)
-- #############################################################################

-- CP-RI01-01 | Objeto: sp_ri01_val_salida_contrato | Tipo: POSITIVO
-- Regla     : RI-01
-- Objetivo  : Validar salida registrada en CALENDARIO_ANUAL del año en curso,
--             >= SYSDATE y con tarifa activa en HIST_PRECIOS.
-- Entrada   : Paquete (6, 6) Safari Kenia, salida 18/12/2026.
-- Esperado  : Ejecución exitosa sin error.
begin
    sp_ri01_val_salida_contrato(
        p_id_paq_turist     => 6,
        p_id_agencia_viajes => 6,
        p_fecha_salida      => date '2026-12-18'
    );
end;
/

-- CP-RI01-02 | Objeto: sp_ri01_val_salida_contrato | Tipo: POSITIVO (BORDE HOY)
-- Regla     : RI-01
-- Objetivo  : Validar salida programada exactamente para TRUNC(SYSDATE) con tarifa activa.
-- Entrada   : Salida temporal en TRUNC(SYSDATE) para paquete (2, 2).
-- Esperado  : Ejecución exitosa sin error + ROLLBACK.
begin
    insert into CALENDARIO_ANUAL (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion)
    values (trunc(sysdate), 2, 2, 'Salida hoy para prueba borde RI-01');

    sp_ri01_val_salida_contrato(2, 2, trunc(sysdate));
end;
/
rollback;

-- CP-RI01-03 | Objeto: sp_ri01_val_salida_contrato | Tipo: NEGATIVO
-- Regla     : RI-01
-- Objetivo  : Rechazar fecha de salida anterior a la fecha actual (pasado).
-- Entrada   : Paquete (6, 6), fecha_salida => TRUNC(SYSDATE) - 1.
-- Esperado  : ORA-20008 (ri-01: la fecha de salida no puede ser anterior a la fecha actual.).
begin
    sp_ri01_val_salida_contrato(6, 6, trunc(sysdate) - 1);
end;
/

-- CP-RI01-04 | Objeto: sp_ri01_val_salida_contrato | Tipo: NEGATIVO
-- Regla     : RI-01
-- Objetivo  : Rechazar fecha de salida de un año distinto al año en curso.
-- Entrada   : Paquete (8, 8), fecha_salida => ADD_MONTHS(TRUNC(SYSDATE), 12).
-- Esperado  : ORA-20009 (ri-01: la fecha de salida debe corresponder al año en curso.).
begin
    sp_ri01_val_salida_contrato(8, 8, add_months(trunc(sysdate), 12));
end;
/

-- CP-RI01-05 | Objeto: sp_ri01_val_salida_contrato | Tipo: NEGATIVO
-- Regla     : RI-01
-- Objetivo  : Rechazar fecha futura del año en curso no registrada en CALENDARIO_ANUAL.
-- Entrada   : Paquete (6, 6), fecha_salida => DATE '2026-12-25'.
-- Esperado  : ORA-20010 (ri-01: la fecha de salida no esta registrada en el calendario anual...).
begin
    sp_ri01_val_salida_contrato(6, 6, date '2026-12-25');
end;
/

-- CP-RI01-06 | Objeto: sp_ri01_val_salida_contrato | Tipo: NEGATIVO
-- Regla     : RI-01
-- Objetivo  : Rechazar salida registrada cuando el paquete no posee tarifa vigente (fecha_fin IS NULL).
-- Entrada   : Salida temporal 20/12/2026 en paquete (1, 1) (tarifa cerrada).
-- Esperado  : ORA-20011 (ri-01: no existe una tarifa vigente registrada para este paquete turistico.).
begin
    insert into CALENDARIO_ANUAL (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion)
    values (date '2026-12-20', 1, 1, 'Salida temporal sin tarifa vigente');

    sp_ri01_val_salida_contrato(1, 1, date '2026-12-20');
end;
/
rollback;


-- =============================================================================
-- SECCIÓN 2: FUNCIONES ALMACENADAS
-- =============================================================================


-- #############################################################################
-- 2.1. FUNCIÓN: fn_calcular_edad_viajero (Cálculo dinámico — Onassis)
-- #############################################################################

-- CP-FNEDAD-01 | Objeto: fn_calcular_edad_viajero | Tipo: POSITIVO
-- Objetivo  : Calcular edad exacta el mismo día del cumpleaños.
-- Esperado  : edad_calculada = 46.
select fn_calcular_edad_viajero(date '1980-01-01', date '2026-01-01') as edad_calculada
from dual;

-- CP-FNEDAD-02 | Objeto: fn_calcular_edad_viajero | Tipo: BORDE
-- Objetivo  : Verificar que 1 día antes del cumpleaños aún no suma el año nuevo.
-- Esperado  : edad_calculada = 40 (no 41).
select fn_calcular_edad_viajero(date '1985-05-15', date '2026-05-14') as edad_calculada
from dual;

-- CP-FNEDAD-03 | Objeto: fn_calcular_edad_viajero | Tipo: POSITIVO (INTEGRACIÓN SQL)
-- Objetivo  : Invocar la función con fecha de referencia por defecto (SYSDATE) sobre VIAJEROS.
-- Esperado  : edad_actual = 46 para Carlos Andrés Pérez Gómez (nac. 01/01/1980).
select id_general,
       primer_nombre || ' ' || primer_apellido as viajero,
       fecha_nacimiento,
       fn_calcular_edad_viajero(fecha_nacimiento) as edad_actual
from VIAJEROS
where id_general = 1;

-- CP-FNEDAD-04 | Objeto: fn_calcular_edad_viajero | Tipo: BORDE (AÑO BISIESTO)
-- Objetivo  : Verificar cálculo correcto para nacido en 29/02/2000.
-- Esperado  : edad_calculada = 26 al 01/03/2026.
select fn_calcular_edad_viajero(date '2000-02-29', date '2026-03-01') as edad_calculada
from dual;

-- CP-FNEDAD-05 | Objeto: fn_calcular_edad_viajero | Tipo: BORDE (FECHA FUTURA)
-- Objetivo  : Garantizar que nunca retorne edades negativas cuando fecha_nacimiento > fecha_ref.
-- Esperado  : edad_calculada = 0.
select fn_calcular_edad_viajero(date '2030-01-01', date '2026-12-08') as edad_calculada
from dual;

-- CP-FNEDAD-06 | Objeto: fn_calcular_edad_viajero | Tipo: NEGATIVO (NULL SAFETY)
-- Objetivo  : Verificar retorno NULL seguro ante fecha_nacimiento NULL.
-- Esperado  : edad_calculada = NULL.
select fn_calcular_edad_viajero(null, date '2026-12-08') as edad_calculada
from dual;


-- #############################################################################
-- 2.2. FUNCIÓN: fn_ri02_convertir_usd_eur (Regla RI-02 — Cristian)
-- #############################################################################

-- CP-RI02-01 | Objeto: fn_ri02_convertir_usd_eur | Tipo: POSITIVO (PAQUETE MIXTO UE)
-- Regla     : RI-02
-- Objetivo  : Convertir USD a EUR para paquete multi-destino que incluye Francia (UE).
-- Entrada   : Paquete (2, 2) Trekking Machu Picchu (Caracas + París), $2,000.00, tasa 0.92.
-- Esperado  : monto_eur = 1840.
select fn_ri02_convertir_usd_eur(2, 2, 2000.00, 0.92) as monto_eur
from dual;

-- CP-RI02-02 | Objeto: fn_ri02_convertir_usd_eur | Tipo: POSITIVO (PAQUETE 100% UE)
-- Regla     : RI-02
-- Objetivo  : Convertir USD a EUR para paquete exclusivamente europeo (París).
-- Entrada   : Paquete (3, 3) París Romántico, $1,800.00, tasa 0.92.
-- Esperado  : monto_eur = 1656.
select fn_ri02_convertir_usd_eur(3, 3, 1800.00, 0.92) as monto_eur
from dual;

-- CP-RI02-03 | Objeto: fn_ri02_convertir_usd_eur | Tipo: POSITIVO (REDONDEO 2 DECIMALES)
-- Regla     : RI-02
-- Objetivo  : Verificar redondeo exacto a 2 decimales en paquete con parada en Italia (UE).
-- Entrada   : Paquete (5, 5) Tokio & Kioto (Tokio + Roma), $2,500.33, tasa 0.917.
-- Esperado  : monto_eur = 2292.8 (2,292.80 EUR).
select fn_ri02_convertir_usd_eur(5, 5, 2500.33, 0.917) as monto_eur
from dual;

-- CP-RI02-04 | Objeto: fn_ri02_convertir_usd_eur | Tipo: NEGATIVO (NO APLICA — ÁFRICA)
-- Regla     : RI-02
-- Objetivo  : Confirmar retorno NULL cuando el paquete no incluye destinos UE.
-- Entrada   : Paquete (6, 6) Safari Kenia (Nairobi, AF), $3,000.00, tasa 0.92.
-- Esperado  : monto_eur = NULL.
select fn_ri02_convertir_usd_eur(6, 6, 3000.00, 0.92) as monto_eur
from dual;

-- CP-RI02-05 | Objeto: fn_ri02_convertir_usd_eur | Tipo: NEGATIVO (NO APLICA — AMÉRICA)
-- Regla     : RI-02
-- Objetivo  : Confirmar retorno NULL para destinos en Norteamérica (USACC/AM).
-- Entrada   : Paquete (8, 8) Ruta 66 USA (Nueva York, AM), $1,900.00, tasa 0.92.
-- Esperado  : monto_eur = NULL.
select fn_ri02_convertir_usd_eur(8, 8, 1900.00, 0.92) as monto_eur
from dual;

-- CP-RI02-06 | Objeto: fn_ri02_convertir_usd_eur | Tipo: BORDE (PAQUETE INEXISTENTE)
-- Regla     : RI-02
-- Objetivo  : Verificar manejo seguro sin error ante paquete inexistente.
-- Entrada   : Paquete inexistente (99, 99), $1,000.00, tasa 0.92.
-- Esperado  : monto_eur = NULL.
select fn_ri02_convertir_usd_eur(99, 99, 1000.00, 0.92) as monto_eur
from dual;


-- =============================================================================
-- SECCIÓN 3: VERIFICACIÓN DE TRIGGERS DML (REGLA DE ARQUITECTURA DEL PROYECTO)
-- =============================================================================
-- Por especificación del proyecto (scripts/03_plsql_programas_triggers.sql),
-- no se implementan triggers DML sobre tablas de Entrada (E) ni Salida (S).
-- =============================================================================

-- CP-TRG-01 | Objeto: ALL_TRIGGERS / ALL_OBJECTS | Tipo: VERIFICACIÓN ARQUITECTÓNICA
-- Objetivo  : Confirmar 0 triggers DML y 8 programas PL/SQL en estado VALID.
select (select count(*)
        from all_triggers
        where owner = sys_context('USERENV', 'CURRENT_SCHEMA')) as total_triggers_dml,
       (select count(*)
        from all_objects
        where owner = sys_context('USERENV', 'CURRENT_SCHEMA')
          and object_type in ('PROCEDURE', 'FUNCTION')
          and status = 'VALID') as total_programas_plsql_validos
from dual;
