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
--   (01_casos_de_prueba_ddl_dml.sql). Contiene 48 casos de prueba exhaustivos
--   (6 casos por cada objeto PL/SQL implementado: positivos, negativos y borde)
--   organizados por tipo de objeto y regla de integridad.
--
-- Garantía de integridad de datos:
--   Todos los casos que ejecutan DML (INSERT / UPDATE) cierran con ROLLBACK
--   (incluyendo el bloque EXCEPTION), dejando intactos los datos base de la BD.
--
-- Instrucciones de ejecución:
--   - JetBrains DataGrip: habilitar DBMS_OUTPUT y ejecutar el script completo
--     o cualquier bloque PL/SQL individualmente.
--   - SQL*Plus: ejecutar con SET SERVEROUTPUT ON;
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
--   los procedimientos y funciones anteriores. Se incluye verificación en
--   USER_TRIGGERS.
-- =============================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED;

-- =============================================================================
-- SECCIÓN 1: PROCEDIMIENTOS ALMACENADOS
-- =============================================================================


-- #############################################################################
-- 1.1. PROCEDIMIENTO: sp_ri11_registrar_itinerario (Regla RI-11 — Onassis)
-- #############################################################################
-- Códigos de error manejados:
--   ORA-20001 : p_estadia_dias IS NULL o <= 0
--   ORA-20002 : Paquete turístico (id_paq_turist, id_agencia_viajes) no existe
--   ORA-20003 : Sumatoria de días acumulados + nuevos supera duracion_total_dias
--   ORA-00001 : Secuencia o ciudad duplicada en el mismo paquete
-- #############################################################################

-- -----------------------------------------------------------------------------
-- CP-RI11-01 | Objeto: sp_ri11_registrar_itinerario | Tipo: POSITIVO
-- Regla     : RI-11
-- Objetivo  : Registrar una parada válida dentro del límite de días del paquete.
-- Entrada   : Paquete temporal (90, 1) de 7 días; parada #1 Caracas (4 días).
-- Esperado  : Inserción exitosa (1 fila en ITINERARIOS) seguida de ROLLBACK.
-- -----------------------------------------------------------------------------
declare
    v_cnt number;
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

    select count(*) into v_cnt
    from ITINERARIOS
    where id_paq_turist = 90 and id_agen_viajes = 1 and secuencia = 1 and estadia_dias = 4;

    if v_cnt = 1 then
        dbms_output.put_line('[PASS] CP-RI11-01 | Parada valida insertada (4 de 7 dias).');
    else
        dbms_output.put_line('[FAIL] CP-RI11-01 | No se encontro el registro insertado.');
    end if;
    rollback;
exception
    when others then
        rollback;
        dbms_output.put_line('[FAIL] CP-RI11-01 | Error inesperado: ' || sqlerrm);
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI11-02 | Objeto: sp_ri11_registrar_itinerario | Tipo: POSITIVO (BORDE)
-- Regla     : RI-11
-- Objetivo  : Registrar múltiples paradas cuya sumatoria iguale exactamente
--             la duración total del paquete (4 + 3 = 7 días).
-- Entrada   : Paquete temporal (90, 1) de 7 días; parada #1 (4d) y #2 (3d).
-- Esperado  : Inserción exitosa de ambas paradas (suma = 7) y ROLLBACK.
-- -----------------------------------------------------------------------------
declare
    v_suma number;
begin
    insert into PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
    values (90, 1, 'Paquete Test RI-11 Borde', 'Paquete temporal para prueba limite exacto', 4, 7);

    sp_ri11_registrar_itinerario(90, 1, 1, 1, 1, 4);
    sp_ri11_registrar_itinerario(90, 1, 2, 2, 2, 3);

    select sum(estadia_dias) into v_suma
    from ITINERARIOS
    where id_paq_turist = 90 and id_agen_viajes = 1;

    if v_suma = 7 then
        dbms_output.put_line('[PASS] CP-RI11-02 | Dos paradas suman exactamente 7/7 dias.');
    else
        dbms_output.put_line('[FAIL] CP-RI11-02 | Suma obtenida incorrecta: ' || nvl(to_char(v_suma), 'NULL'));
    end if;
    rollback;
exception
    when others then
        rollback;
        dbms_output.put_line('[FAIL] CP-RI11-02 | Error inesperado: ' || sqlerrm);
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI11-03 | Objeto: sp_ri11_registrar_itinerario | Tipo: NEGATIVO
-- Regla     : RI-11
-- Objetivo  : Rechazar estadía igual a 0 días.
-- Entrada   : Paquete (1, 1), p_estadia_dias => 0.
-- Esperado  : Excepción ORA-20001.
-- -----------------------------------------------------------------------------
begin
    sp_ri11_registrar_itinerario(1, 1, 2, 2, 2, 0);
    rollback;
    dbms_output.put_line('[FAIL] CP-RI11-03 | Se esperaba ORA-20001 y el procedimiento tuvo exito.');
exception
    when others then
        rollback;
        if sqlcode = -20001 then
            dbms_output.put_line('[PASS] CP-RI11-03 | Rechazo esperado ORA-20001: ' || sqlerrm);
        else
            dbms_output.put_line('[FAIL] CP-RI11-03 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI11-04 | Objeto: sp_ri11_registrar_itinerario | Tipo: NEGATIVO
-- Regla     : RI-11
-- Objetivo  : Rechazar estadía NULL.
-- Entrada   : Paquete (1, 1), p_estadia_dias => NULL.
-- Esperado  : Excepción ORA-20001.
-- -----------------------------------------------------------------------------
begin
    sp_ri11_registrar_itinerario(1, 1, 2, 2, 2, null);
    rollback;
    dbms_output.put_line('[FAIL] CP-RI11-04 | Se esperaba ORA-20001 y el procedimiento tuvo exito.');
exception
    when others then
        rollback;
        if sqlcode = -20001 then
            dbms_output.put_line('[PASS] CP-RI11-04 | Rechazo esperado ORA-20001 (NULL): ' || sqlerrm);
        else
            dbms_output.put_line('[FAIL] CP-RI11-04 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI11-05 | Objeto: sp_ri11_registrar_itinerario | Tipo: NEGATIVO
-- Regla     : RI-11
-- Objetivo  : Rechazar registro de itinerario sobre un paquete inexistente.
-- Entrada   : Paquete inexistente (99, 1), estadía 2 días.
-- Esperado  : Excepción ORA-20002.
-- -----------------------------------------------------------------------------
begin
    sp_ri11_registrar_itinerario(99, 1, 1, 1, 1, 2);
    rollback;
    dbms_output.put_line('[FAIL] CP-RI11-05 | Se esperaba ORA-20002 y el procedimiento tuvo exito.');
exception
    when others then
        rollback;
        if sqlcode = -20002 then
            dbms_output.put_line('[PASS] CP-RI11-05 | Rechazo esperado ORA-20002: ' || sqlerrm);
        else
            dbms_output.put_line('[FAIL] CP-RI11-05 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI11-06 | Objeto: sp_ri11_registrar_itinerario | Tipo: NEGATIVO
-- Regla     : RI-11
-- Objetivo  : Rechazar parada cuya sumatoria de días exceda duracion_total_dias.
-- Entrada   : Paquete (2, 2) ya tiene 5/5 días acumulados; intentar agregar 1 día.
-- Esperado  : Excepción ORA-20003.
-- -----------------------------------------------------------------------------
begin
    sp_ri11_registrar_itinerario(2, 2, 2, 2, 3, 1);
    rollback;
    dbms_output.put_line('[FAIL] CP-RI11-06 | Se esperaba ORA-20003 y el procedimiento tuvo exito.');
exception
    when others then
        rollback;
        if sqlcode = -20003 then
            dbms_output.put_line('[PASS] CP-RI11-06 | Rechazo esperado ORA-20003: ' || sqlerrm);
        else
            dbms_output.put_line('[FAIL] CP-RI11-06 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/


-- #############################################################################
-- 1.2. PROCEDIMIENTO: sp_ri13_val_contrato_agencia (Regla RI-13 — Onassis)
-- #############################################################################
-- Códigos de error manejados:
--   ORA-20004 : Registro de cliente inexistente o de otra agencia en REG_AGENCIAS
--   ORA-20005 : Asesor inexistente, de otra agencia o no vigente en fecha_emision
-- #############################################################################

-- -----------------------------------------------------------------------------
-- CP-RI13-01 | Objeto: sp_ri13_val_contrato_agencia | Tipo: POSITIVO
-- Regla     : RI-13
-- Objetivo  : Validar cliente y asesor activos pertenecientes a la misma agencia.
-- Entrada   : Agencia 4, cliente registrado 14, asesor 4 (vigente), fecha hoy.
-- Esperado  : Validación exitosa sin excepción.
-- -----------------------------------------------------------------------------
begin
    sp_ri13_val_contrato_agencia(
        p_id_agencia_viajes => 4,
        p_nro_reg_client    => 14,
        p_id_asesor         => 4,
        p_fecha_emision     => trunc(sysdate)
    );
    dbms_output.put_line('[PASS] CP-RI13-01 | Cliente 14 y asesor activo 4 validos para agencia 4.');
exception
    when others then
        dbms_output.put_line('[FAIL] CP-RI13-01 | Error inesperado: ' || sqlerrm);
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI13-02 | Objeto: sp_ri13_val_contrato_agencia | Tipo: POSITIVO (SIN ASESOR)
-- Regla     : RI-13
-- Objetivo  : Validar contrato sin asesor asignado (p_id_asesor IS NULL).
-- Entrada   : Agencia 1, cliente registrado 11, asesor NULL, fecha hoy.
-- Esperado  : Validación exitosa sin excepción.
-- -----------------------------------------------------------------------------
begin
    sp_ri13_val_contrato_agencia(
        p_id_agencia_viajes => 1,
        p_nro_reg_client    => 11,
        p_id_asesor         => null,
        p_fecha_emision     => trunc(sysdate)
    );
    dbms_output.put_line('[PASS] CP-RI13-02 | Cliente 11 valido sin asesor asignado (NULL).');
exception
    when others then
        dbms_output.put_line('[FAIL] CP-RI13-02 | Error inesperado: ' || sqlerrm);
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI13-03 | Objeto: sp_ri13_val_contrato_agencia | Tipo: POSITIVO (HISTÓRICO)
-- Regla     : RI-13
-- Objetivo  : Validar asesor finalizado cuando fecha_emision cae dentro de su
--             ventana histórica [fecha_inicio, fecha_fin].
-- Entrada   : Agencia 1, cliente 11, asesor 1 (vigente 01/01/2023..01/01/2024),
--             fecha_emision = 15/06/2023.
-- Esperado  : Validación exitosa sin excepción.
-- -----------------------------------------------------------------------------
begin
    sp_ri13_val_contrato_agencia(
        p_id_agencia_viajes => 1,
        p_nro_reg_client    => 11,
        p_id_asesor         => 1,
        p_fecha_emision     => date '2023-06-15'
    );
    dbms_output.put_line('[PASS] CP-RI13-03 | Asesor 1 valido dentro de su ventana historica (15/06/2023).');
exception
    when others then
        dbms_output.put_line('[FAIL] CP-RI13-03 | Error inesperado: ' || sqlerrm);
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI13-04 | Objeto: sp_ri13_val_contrato_agencia | Tipo: NEGATIVO
-- Regla     : RI-13
-- Objetivo  : Rechazar cliente registrado en una agencia distinta a la del contrato.
-- Entrada   : Agencia 4, cliente 11 (pertenece a agencia 1), asesor 4.
-- Esperado  : Excepción ORA-20004.
-- -----------------------------------------------------------------------------
begin
    sp_ri13_val_contrato_agencia(
        p_id_agencia_viajes => 4,
        p_nro_reg_client    => 11,
        p_id_asesor         => 4,
        p_fecha_emision     => trunc(sysdate)
    );
    dbms_output.put_line('[FAIL] CP-RI13-04 | Se esperaba ORA-20004 y la validacion paso.');
exception
    when others then
        if sqlcode = -20004 then
            dbms_output.put_line('[PASS] CP-RI13-04 | Rechazo esperado ORA-20004: ' || sqlerrm);
        else
            dbms_output.put_line('[FAIL] CP-RI13-04 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI13-05 | Objeto: sp_ri13_val_contrato_agencia | Tipo: NEGATIVO
-- Regla     : RI-13
-- Objetivo  : Rechazar asesor que pertenece a otra agencia.
-- Entrada   : Agencia 4, cliente válido 14, asesor 5 (pertenece a agencia 5).
-- Esperado  : Excepción ORA-20005.
-- -----------------------------------------------------------------------------
begin
    sp_ri13_val_contrato_agencia(
        p_id_agencia_viajes => 4,
        p_nro_reg_client    => 14,
        p_id_asesor         => 5,
        p_fecha_emision     => trunc(sysdate)
    );
    dbms_output.put_line('[FAIL] CP-RI13-05 | Se esperaba ORA-20005 y la validacion paso.');
exception
    when others then
        if sqlcode = -20005 then
            dbms_output.put_line('[PASS] CP-RI13-05 | Rechazo esperado ORA-20005: ' || sqlerrm);
        else
            dbms_output.put_line('[FAIL] CP-RI13-05 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI13-06 | Objeto: sp_ri13_val_contrato_agencia | Tipo: NEGATIVO
-- Regla     : RI-13
-- Objetivo  : Rechazar asesor cuya vigencia ya finalizó antes de fecha_emision.
-- Entrada   : Agencia 1, cliente 11, asesor 1 (fecha_fin = 01/01/2024),
--             fecha_emision = 01/06/2026.
-- Esperado  : Excepción ORA-20005.
-- -----------------------------------------------------------------------------
begin
    sp_ri13_val_contrato_agencia(
        p_id_agencia_viajes => 1,
        p_nro_reg_client    => 11,
        p_id_asesor         => 1,
        p_fecha_emision     => date '2026-06-01'
    );
    dbms_output.put_line('[FAIL] CP-RI13-06 | Se esperaba ORA-20005 y la validacion paso.');
exception
    when others then
        if sqlcode = -20005 then
            dbms_output.put_line('[PASS] CP-RI13-06 | Rechazo esperado ORA-20005 (asesor finalizado): ' || sqlerrm);
        else
            dbms_output.put_line('[FAIL] CP-RI13-06 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/


-- #############################################################################
-- 1.3. PROCEDIMIENTO: sp_registrar_paquete_contrato (RI-13 / Contratos — Onassis)
-- #############################################################################
-- Códigos de error manejados:
--   ORA-20004 : Cliente inválido / de otra agencia (delegado a sp_ri13_val_contrato_agencia)
--   ORA-20005 : Asesor inválido / no vigente (delegado a sp_ri13_val_contrato_agencia)
--   ORA-00001 : Número de factura duplicado o PK duplicada
--   ORA-02290 : Violación de CHECK (cost_total <= 0 o fecha_aprob < fecha_emision)
-- #############################################################################

-- -----------------------------------------------------------------------------
-- CP-REGCON-01 | Objeto: sp_registrar_paquete_contrato | Tipo: POSITIVO
-- Regla     : RI-13 / Inserción de contrato con asesor activo
-- Objetivo  : Registrar contrato válido con presupuesto explícito y asesor activo.
-- Entrada   : Paquete (4, 4), costo 2200, factura 81, cliente 14, asesor 4,
--             presupuesto 81.
-- Esperado  : 1 fila insertada en PAQUETE_CONTRATOS y ROLLBACK.
-- -----------------------------------------------------------------------------
declare
    v_cnt number;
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

    select count(*) into v_cnt
    from PAQUETE_CONTRATOS
    where nro_presupuesto = 81 and id_paq_turist = 4 and id_agencia_viajes = 4 and nro_factura = 81;

    if v_cnt = 1 then
        dbms_output.put_line('[PASS] CP-REGCON-01 | Contrato 81 registrado con asesor activo 4.');
    else
        dbms_output.put_line('[FAIL] CP-REGCON-01 | No se encontro el contrato insertado.');
    end if;
    rollback;
exception
    when others then
        rollback;
        dbms_output.put_line('[FAIL] CP-REGCON-01 | Error inesperado: ' || sqlerrm);
end;
/

-- -----------------------------------------------------------------------------
-- CP-REGCON-02 | Objeto: sp_registrar_paquete_contrato | Tipo: POSITIVO (SIN ASESOR)
-- Regla     : RI-13 / Contrato sin asesor (p_id_asesor => NULL)
-- Objetivo  : Registrar contrato válido sin asesor asignado.
-- Entrada   : Paquete (6, 6), costo 3000, factura 82, cliente 16, asesor NULL,
--             presupuesto 82.
-- Esperado  : 1 fila insertada con id_asesor IS NULL y ROLLBACK.
-- -----------------------------------------------------------------------------
declare
    v_cnt number;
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

    select count(*) into v_cnt
    from PAQUETE_CONTRATOS
    where nro_presupuesto = 82 and id_paq_turist = 6 and id_agencia_viajes = 6 and id_asesor is null;

    if v_cnt = 1 then
        dbms_output.put_line('[PASS] CP-REGCON-02 | Contrato 82 registrado sin asesor (NULL).');
    else
        dbms_output.put_line('[FAIL] CP-REGCON-02 | No se encontro el contrato sin asesor.');
    end if;
    rollback;
exception
    when others then
        rollback;
        dbms_output.put_line('[FAIL] CP-REGCON-02 | Error inesperado: ' || sqlerrm);
end;
/

-- -----------------------------------------------------------------------------
-- CP-REGCON-03 | Objeto: sp_registrar_paquete_contrato | Tipo: NEGATIVO
-- Regla     : RI-13
-- Objetivo  : Rechazar registro cuando el cliente no pertenece a la agencia.
-- Entrada   : Paquete (4, 4), cliente 11 (de agencia 1), asesor 4.
-- Esperado  : Excepción ORA-20004.
-- -----------------------------------------------------------------------------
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
    rollback;
    dbms_output.put_line('[FAIL] CP-REGCON-03 | Se esperaba ORA-20004 y el contrato se registro.');
exception
    when others then
        rollback;
        if sqlcode = -20004 then
            dbms_output.put_line('[PASS] CP-REGCON-03 | Rechazo esperado ORA-20004: ' || sqlerrm);
        else
            dbms_output.put_line('[FAIL] CP-REGCON-03 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-REGCON-04 | Objeto: sp_registrar_paquete_contrato | Tipo: NEGATIVO
-- Regla     : RI-13
-- Objetivo  : Rechazar registro con asesor finalizado en la fecha de emisión.
-- Entrada   : Paquete (1, 1), cliente 11, asesor 1 (finalizado 01/01/2024),
--             fecha_emision = 01/05/2026.
-- Esperado  : Excepción ORA-20005.
-- -----------------------------------------------------------------------------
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
    rollback;
    dbms_output.put_line('[FAIL] CP-REGCON-04 | Se esperaba ORA-20005 y el contrato se registro.');
exception
    when others then
        rollback;
        if sqlcode = -20005 then
            dbms_output.put_line('[PASS] CP-REGCON-04 | Rechazo esperado ORA-20005: ' || sqlerrm);
        else
            dbms_output.put_line('[FAIL] CP-REGCON-04 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-REGCON-05 | Objeto: sp_registrar_paquete_contrato | Tipo: NEGATIVO
-- Regla     : Unicidad de nro_factura (UNIQUE)
-- Objetivo  : Rechazar registro con número de factura ya utilizado (54).
-- Entrada   : Paquete (4, 4), cliente 14, asesor 4, p_nro_factura => 54.
-- Esperado  : Excepción ORA-00001.
-- -----------------------------------------------------------------------------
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
    rollback;
    dbms_output.put_line('[FAIL] CP-REGCON-05 | Se esperaba ORA-00001 y el contrato se registro.');
exception
    when others then
        rollback;
        if sqlcode = -1 then
            dbms_output.put_line('[PASS] CP-REGCON-05 | Rechazo esperado ORA-00001 (factura duplicada).');
        else
            dbms_output.put_line('[FAIL] CP-REGCON-05 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-REGCON-06 | Objeto: sp_registrar_paquete_contrato | Tipo: NEGATIVO
-- Regla     : RI-07 (CHECK cost_total > 0)
-- Objetivo  : Rechazar contrato con costo total negativo o cero.
-- Entrada   : Paquete (4, 4), cliente 14, asesor 4, p_cost_total => -100.
-- Esperado  : Excepción ORA-02290.
-- -----------------------------------------------------------------------------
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
    rollback;
    dbms_output.put_line('[FAIL] CP-REGCON-06 | Se esperaba ORA-02290 y el contrato se registro.');
exception
    when others then
        rollback;
        if sqlcode = -2290 then
            dbms_output.put_line('[PASS] CP-REGCON-06 | Rechazo esperado ORA-02290 (costo <= 0).');
        else
            dbms_output.put_line('[FAIL] CP-REGCON-06 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/


-- #############################################################################
-- 1.4. PROCEDIMIENTO: sp_ri17_registrar_pasajero (Regla RI-17 — Onassis)
-- #############################################################################
-- Códigos de error manejados:
--   ORA-20006 : Contrato destino no existe en PAQUETE_CONTRATOS
--   ORA-20007 : Ventana [fecha_salida, fecha_salida + duracion_total_dias]
--               se solapa con otro contrato del mismo viajero
--   ORA-00001 : Viajero ya registrado en el mismo contrato (PK DET_PASAJEROS)
-- #############################################################################

-- -----------------------------------------------------------------------------
-- CP-RI17-01 | Objeto: sp_ri17_registrar_pasajero | Tipo: POSITIVO
-- Regla     : RI-17
-- Objetivo  : Registrar viajero en un segundo contrato con fechas sin solapamiento.
-- Entrada   : Viajero 1 (tiene contrato 1: 15/01/2024..22/01/2024) en
--             contrato 6 (18/12/2026..24/12/2026).
-- Esperado  : Inserción exitosa en DET_PASAJEROS y ROLLBACK.
-- -----------------------------------------------------------------------------
declare
    v_cnt number;
begin
    sp_ri17_registrar_pasajero(
        p_id_vjro        => 1,
        p_id_pqte_contr  => 6,
        p_id_pqte_turist => 6,
        p_id_agen_vje    => 6
    );

    select count(*) into v_cnt
    from DET_PASAJEROS
    where id_vjro = 1 and id_pqte_contr = 6 and id_pqte_turist = 6 and id_agen_vje = 6;

    if v_cnt = 1 then
        dbms_output.put_line('[PASS] CP-RI17-01 | Viajero 1 registrado en contrato 6 sin solapamiento.');
    else
        dbms_output.put_line('[FAIL] CP-RI17-01 | No se encontro el registro en DET_PASAJEROS.');
    end if;
    rollback;
exception
    when others then
        rollback;
        dbms_output.put_line('[FAIL] CP-RI17-01 | Error inesperado: ' || sqlerrm);
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI17-02 | Objeto: sp_ri17_registrar_pasajero | Tipo: POSITIVO (BORDE)
-- Regla     : RI-17
-- Objetivo  : Permitir registro en contrato que inicia exactamente 1 día después
--             del retorno del viaje existente (ventanas adyacentes sin solape).
-- Entrada   : Contrato temporal 91 (paquete (2, 2), 5 días) saliendo 23/01/2024
--             (contrato 1 del viajero 1 termina el 22/01/2024).
-- Esperado  : Inserción exitosa y ROLLBACK.
-- -----------------------------------------------------------------------------
declare
    v_cnt number;
begin
    insert into PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
    values (91, 2, 2, date '2024-01-10', date '2024-01-10', 2000, 91, 12, null, date '2024-01-23');

    sp_ri17_registrar_pasajero(1, 91, 2, 2);

    select count(*) into v_cnt
    from DET_PASAJEROS
    where id_vjro = 1 and id_pqte_contr = 91;

    if v_cnt = 1 then
        dbms_output.put_line('[PASS] CP-RI17-02 | Ventana adyacente (23/01 tras retorno 22/01) aceptada.');
    else
        dbms_output.put_line('[FAIL] CP-RI17-02 | No se inserto el pasajero en ventana adyacente.');
    end if;
    rollback;
exception
    when others then
        rollback;
        dbms_output.put_line('[FAIL] CP-RI17-02 | Error inesperado: ' || sqlerrm);
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI17-03 | Objeto: sp_ri17_registrar_pasajero | Tipo: NEGATIVO
-- Regla     : RI-17
-- Objetivo  : Rechazar registro de pasajero en un contrato inexistente.
-- Entrada   : Viajero 1, contrato inexistente (99, 1, 1).
-- Esperado  : Excepción ORA-20006.
-- -----------------------------------------------------------------------------
begin
    sp_ri17_registrar_pasajero(1, 99, 1, 1);
    rollback;
    dbms_output.put_line('[FAIL] CP-RI17-03 | Se esperaba ORA-20006 y tuvo exito.');
exception
    when others then
        rollback;
        if sqlcode = -20006 then
            dbms_output.put_line('[PASS] CP-RI17-03 | Rechazo esperado ORA-20006: ' || sqlerrm);
        else
            dbms_output.put_line('[FAIL] CP-RI17-03 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI17-04 | Objeto: sp_ri17_registrar_pasajero | Tipo: NEGATIVO
-- Regla     : RI-17
-- Objetivo  : Rechazar solapamiento parcial de fechas para el mismo viajero.
-- Entrada   : Contrato temporal 92 (paquete (2, 2), 5 días: 18/01..23/01/2024)
--             solapa con contrato 1 del viajero 1 (15/01..22/01/2024).
-- Esperado  : Excepción ORA-20007.
-- -----------------------------------------------------------------------------
begin
    insert into PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
    values (92, 2, 2, date '2024-01-10', date '2024-01-10', 2000, 92, 12, null, date '2024-01-18');

    sp_ri17_registrar_pasajero(1, 92, 2, 2);
    rollback;
    dbms_output.put_line('[FAIL] CP-RI17-04 | Se esperaba ORA-20007 por solapamiento parcial.');
exception
    when others then
        rollback;
        if sqlcode = -20007 then
            dbms_output.put_line('[PASS] CP-RI17-04 | Rechazo esperado ORA-20007 (solape parcial): ' || sqlerrm);
        else
            dbms_output.put_line('[FAIL] CP-RI17-04 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI17-05 | Objeto: sp_ri17_registrar_pasajero | Tipo: NEGATIVO (BORDE)
-- Regla     : RI-17
-- Objetivo  : Rechazar solapamiento en el día exacto de retorno del viaje previo.
-- Entrada   : Contrato temporal 93 saliendo el 22/01/2024 (exactamente el día
--             de retorno del contrato 1 del viajero 1: 15/01 + 7d = 22/01/2024).
-- Esperado  : Excepción ORA-20007.
-- -----------------------------------------------------------------------------
begin
    insert into PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
    values (93, 2, 2, date '2024-01-10', date '2024-01-10', 2000, 93, 12, null, date '2024-01-22');

    sp_ri17_registrar_pasajero(1, 93, 2, 2);
    rollback;
    dbms_output.put_line('[FAIL] CP-RI17-05 | Se esperaba ORA-20007 en dia limite exacto.');
exception
    when others then
        rollback;
        if sqlcode = -20007 then
            dbms_output.put_line('[PASS] CP-RI17-05 | Rechazo esperado ORA-20007 (dia limite 22/01): ' || sqlerrm);
        else
            dbms_output.put_line('[FAIL] CP-RI17-05 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI17-06 | Objeto: sp_ri17_registrar_pasajero | Tipo: NEGATIVO
-- Regla     : PK compuesta DET_PASAJEROS
-- Objetivo  : Rechazar inserción duplicada del mismo viajero en el mismo contrato.
-- Entrada   : Viajero 1 en contrato (1, 1, 1) ya existente.
-- Esperado  : Excepción ORA-00001.
-- -----------------------------------------------------------------------------
begin
    sp_ri17_registrar_pasajero(1, 1, 1, 1);
    rollback;
    dbms_output.put_line('[FAIL] CP-RI17-06 | Se esperaba ORA-00001 por duplicado en mismo contrato.');
exception
    when others then
        rollback;
        if sqlcode = -1 then
            dbms_output.put_line('[PASS] CP-RI17-06 | Rechazo esperado ORA-00001 (duplicado en DET_PASAJEROS).');
        else
            dbms_output.put_line('[FAIL] CP-RI17-06 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/


-- #############################################################################
-- 1.5. PROCEDIMIENTO: sp_ri09_registrar_precio (Regla RI-09 — Cristian)
-- #############################################################################
-- Contrato de salida:
--   p_resultado OUT VARCHAR2 -> inicia con 'ok:' si registra correctamente,
--                               o con 'error:' / 'error inesperado:' si rechaza.
-- #############################################################################

-- -----------------------------------------------------------------------------
-- CP-RI09-01 | Objeto: sp_ri09_registrar_precio | Tipo: POSITIVO
-- Regla     : RI-09 (Cierre lógico automático de tarifa activa anterior)
-- Objetivo  : Registrar nueva tarifa activa (fecha_fin NULL) sobre paquete (2, 2)
--             verificando que la tarifa previa (desde 01/01/2023) se cierre con
--             fecha_fin = 31/12/2025.
-- Entrada   : Paquete (2, 2), inicio 01/01/2026, fin NULL, costo 235.00.
-- Esperado  : p_resultado LIKE 'ok:%', 1 tarifa activa y tarifa anterior cerrada.
-- -----------------------------------------------------------------------------
declare
    v_res       varchar2(400);
    v_fecha_fin date;
    v_activas   number;
begin
    sp_ri09_registrar_precio(2, 2, date '2026-01-01', null, 235.00, v_res);

    select fecha_fin into v_fecha_fin
    from HIST_PRECIOS
    where id_paq_turist = 2 and id_agencia_viajes = 2 and fecha_inicio = date '2023-01-01';

    select count(*) into v_activas
    from HIST_PRECIOS
    where id_paq_turist = 2 and id_agencia_viajes = 2 and fecha_fin is null;

    if v_res like 'ok:%' and v_fecha_fin = date '2025-12-31' and v_activas = 1 then
        dbms_output.put_line('[PASS] CP-RI09-01 | Tarifa activa anterior cerrada (31/12/2025) y nueva activa registrada.');
    else
        dbms_output.put_line('[FAIL] CP-RI09-01 | Resultado=' || v_res || ', prev_fin=' || to_char(v_fecha_fin, 'DD/MM/YYYY') || ', activas=' || v_activas);
    end if;
    rollback;
exception
    when others then
        rollback;
        dbms_output.put_line('[FAIL] CP-RI09-01 | Error inesperado: ' || sqlerrm);
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI09-02 | Objeto: sp_ri09_registrar_precio | Tipo: POSITIVO
-- Regla     : RI-09 (Registro de tarifa histórica cerrada sin solapamiento)
-- Objetivo  : Registrar período cerrado consecutivo al existente (2024 en paq. 1).
-- Entrada   : Paquete (1, 1), inicio 01/01/2024, fin 31/12/2024, costo 165.00.
-- Esperado  : p_resultado LIKE 'ok:%' y fila insertada en HIST_PRECIOS.
-- -----------------------------------------------------------------------------
declare
    v_res varchar2(400);
    v_cnt number;
begin
    sp_ri09_registrar_precio(1, 1, date '2024-01-01', date '2024-12-31', 165.00, v_res);

    select count(*) into v_cnt
    from HIST_PRECIOS
    where id_paq_turist = 1 and id_agencia_viajes = 1 and fecha_inicio = date '2024-01-01' and cost_base_dia = 165.00;

    if v_res like 'ok:%' and v_cnt = 1 then
        dbms_output.put_line('[PASS] CP-RI09-02 | Periodo cerrado no solapado registrado: ' || v_res);
    else
        dbms_output.put_line('[FAIL] CP-RI09-02 | Resultado=' || v_res || ', cnt=' || v_cnt);
    end if;
    rollback;
exception
    when others then
        rollback;
        dbms_output.put_line('[FAIL] CP-RI09-02 | Error inesperado: ' || sqlerrm);
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI09-03 | Objeto: sp_ri09_registrar_precio | Tipo: NEGATIVO
-- Regla     : RI-09 / RI-07
-- Objetivo  : Rechazar costo diario igual o menor a 0.
-- Entrada   : Paquete (1, 1), inicio 01/01/2025, fin NULL, costo 0.
-- Esperado  : p_resultado = 'error: el costo base por dia debe ser mayor a 0.'
-- -----------------------------------------------------------------------------
declare
    v_res varchar2(400);
begin
    sp_ri09_registrar_precio(1, 1, date '2025-01-01', null, 0, v_res);
    rollback;
    if lower(v_res) like 'error:%costo base por dia%' then
        dbms_output.put_line('[PASS] CP-RI09-03 | Rechazo controlado: ' || v_res);
    else
        dbms_output.put_line('[FAIL] CP-RI09-03 | Resultado inesperado: ' || v_res);
    end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI09-04 | Objeto: sp_ri09_registrar_precio | Tipo: NEGATIVO
-- Regla     : RI-09 / RI-08
-- Objetivo  : Rechazar intervalo donde fecha_fin <= fecha_inicio.
-- Entrada   : Paquete (1, 1), inicio 01/06/2025, fin 01/06/2025, costo 170.00.
-- Esperado  : p_resultado = 'error: la fecha de fin debe ser mayor a la fecha de inicio.'
-- -----------------------------------------------------------------------------
declare
    v_res varchar2(400);
begin
    sp_ri09_registrar_precio(1, 1, date '2025-06-01', date '2025-06-01', 170.00, v_res);
    rollback;
    if lower(v_res) like 'error:%fecha de fin debe ser mayor%' then
        dbms_output.put_line('[PASS] CP-RI09-04 | Rechazo controlado: ' || v_res);
    else
        dbms_output.put_line('[FAIL] CP-RI09-04 | Resultado inesperado: ' || v_res);
    end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI09-05 | Objeto: sp_ri09_registrar_precio | Tipo: NEGATIVO
-- Regla     : RI-09 (No solapamiento de tarifas históricas)
-- Objetivo  : Rechazar período que se solapa con tarifa cerrada existente
--             (paquete (1, 1) tiene 01/01/2023..31/12/2023).
-- Entrada   : Paquete (1, 1), inicio 01/06/2023, fin 01/06/2024, costo 160.00.
-- Esperado  : p_resultado indica solapamiento con período existente.
-- -----------------------------------------------------------------------------
declare
    v_res varchar2(400);
begin
    sp_ri09_registrar_precio(1, 1, date '2023-06-01', date '2024-06-01', 160.00, v_res);
    rollback;
    if lower(v_res) like 'error:%se solapa%' then
        dbms_output.put_line('[PASS] CP-RI09-05 | Rechazo controlado por solapamiento: ' || v_res);
    else
        dbms_output.put_line('[FAIL] CP-RI09-05 | Resultado inesperado: ' || v_res);
    end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI09-06 | Objeto: sp_ri09_registrar_precio | Tipo: NEGATIVO
-- Regla     : Integridad referencial (FK hacia PAQUETE_TURISTICO)
-- Objetivo  : Verificar manejo controlado de paquete inexistente en EXCEPTION.
-- Entrada   : Paquete inexistente (99, 99), inicio 01/01/2026, fin NULL, costo 180.
-- Esperado  : p_resultado LIKE 'error inesperado:%ORA-02291%'.
-- -----------------------------------------------------------------------------
declare
    v_res varchar2(400);
begin
    sp_ri09_registrar_precio(99, 99, date '2026-01-01', null, 180.00, v_res);
    rollback;
    if lower(v_res) like 'error inesperado:%ora-02291%' then
        dbms_output.put_line('[PASS] CP-RI09-06 | Manejo controlado de FK inexistente: ' || v_res);
    else
        dbms_output.put_line('[FAIL] CP-RI09-06 | Resultado inesperado: ' || v_res);
    end if;
end;
/


-- #############################################################################
-- 1.6. PROCEDIMIENTO: sp_ri01_val_salida_contrato (Regla RI-01 — Cristian)
-- #############################################################################
-- Códigos de error manejados:
--   ORA-20008 : fecha_salida anterior a TRUNC(SYSDATE)
--   ORA-20009 : fecha_salida pertenece a un año distinto al año en curso
--   ORA-20010 : fecha_salida no existe en CALENDARIO_ANUAL para el paquete
--   ORA-20011 : paquete sin tarifa vigente (fecha_fin IS NULL) en HIST_PRECIOS
-- #############################################################################

-- -----------------------------------------------------------------------------
-- CP-RI01-01 | Objeto: sp_ri01_val_salida_contrato | Tipo: POSITIVO
-- Regla     : RI-01
-- Objetivo  : Validar salida registrada en CALENDARIO_ANUAL del año en curso,
--             >= SYSDATE y con tarifa activa en HIST_PRECIOS.
-- Entrada   : Paquete (6, 6) Safari Kenia, salida 18/12/2026 (tarifa activa $300).
-- Esperado  : Validación exitosa sin excepción.
-- -----------------------------------------------------------------------------
begin
    sp_ri01_val_salida_contrato(
        p_id_paq_turist     => 6,
        p_id_agencia_viajes => 6,
        p_fecha_salida      => date '2026-12-18'
    );
    dbms_output.put_line('[PASS] CP-RI01-01 | Salida 18/12/2026 de paquete (6,6) paso todas las validaciones RI-01.');
exception
    when others then
        dbms_output.put_line('[FAIL] CP-RI01-01 | Error inesperado: ' || sqlerrm);
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI01-02 | Objeto: sp_ri01_val_salida_contrato | Tipo: POSITIVO (BORDE HOY)
-- Regla     : RI-01
-- Objetivo  : Validar que una salida programada exactamente para hoy (TRUNC(SYSDATE))
--             en paquete con tarifa activa sea aceptada.
-- Entrada   : Inserción temporal en CALENDARIO_ANUAL para paquete (2, 2) hoy.
-- Esperado  : Validación exitosa sin excepción seguida de ROLLBACK.
-- -----------------------------------------------------------------------------
begin
    insert into CALENDARIO_ANUAL (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion)
    values (trunc(sysdate), 2, 2, 'Salida hoy para prueba borde RI-01');

    sp_ri01_val_salida_contrato(2, 2, trunc(sysdate));
    dbms_output.put_line('[PASS] CP-RI01-02 | Salida exactamente en TRUNC(SYSDATE) aceptada.');
    rollback;
exception
    when others then
        rollback;
        dbms_output.put_line('[FAIL] CP-RI01-02 | Error inesperado: ' || sqlerrm);
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI01-03 | Objeto: sp_ri01_val_salida_contrato | Tipo: NEGATIVO
-- Regla     : RI-01
-- Objetivo  : Rechazar fecha de salida anterior a la fecha actual (pasado).
-- Entrada   : Paquete (6, 6), fecha_salida => TRUNC(SYSDATE) - 1.
-- Esperado  : Excepción ORA-20008.
-- -----------------------------------------------------------------------------
begin
    sp_ri01_val_salida_contrato(6, 6, trunc(sysdate) - 1);
    dbms_output.put_line('[FAIL] CP-RI01-03 | Se esperaba ORA-20008 por fecha en el pasado.');
exception
    when others then
        if sqlcode = -20008 then
            dbms_output.put_line('[PASS] CP-RI01-03 | Rechazo esperado ORA-20008: ' || sqlerrm);
        else
            dbms_output.put_line('[FAIL] CP-RI01-03 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI01-04 | Objeto: sp_ri01_val_salida_contrato | Tipo: NEGATIVO
-- Regla     : RI-01
-- Objetivo  : Rechazar fecha de salida correspondiente a un año distinto al actual.
-- Entrada   : Paquete (8, 8), fecha_salida => ADD_MONTHS(TRUNC(SYSDATE), 12).
-- Esperado  : Excepción ORA-20009.
-- -----------------------------------------------------------------------------
begin
    sp_ri01_val_salida_contrato(8, 8, add_months(trunc(sysdate), 12));
    dbms_output.put_line('[FAIL] CP-RI01-04 | Se esperaba ORA-20009 por anio distinto al actual.');
exception
    when others then
        if sqlcode = -20009 then
            dbms_output.put_line('[PASS] CP-RI01-04 | Rechazo esperado ORA-20009: ' || sqlerrm);
        else
            dbms_output.put_line('[FAIL] CP-RI01-04 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI01-05 | Objeto: sp_ri01_val_salida_contrato | Tipo: NEGATIVO
-- Regla     : RI-01
-- Objetivo  : Rechazar fecha futura del año en curso NO registrada en CALENDARIO_ANUAL.
-- Entrada   : Paquete (6, 6), fecha_salida => DATE '2026-12-25' (no registrada).
-- Esperado  : Excepción ORA-20010.
-- -----------------------------------------------------------------------------
begin
    sp_ri01_val_salida_contrato(6, 6, date '2026-12-25');
    dbms_output.put_line('[FAIL] CP-RI01-05 | Se esperaba ORA-20010 por fecha no registrada en calendario.');
exception
    when others then
        if sqlcode = -20010 then
            dbms_output.put_line('[PASS] CP-RI01-05 | Rechazo esperado ORA-20010: ' || sqlerrm);
        else
            dbms_output.put_line('[FAIL] CP-RI01-05 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI01-06 | Objeto: sp_ri01_val_salida_contrato | Tipo: NEGATIVO
-- Regla     : RI-01
-- Objetivo  : Rechazar salida registrada en CALENDARIO_ANUAL cuando el paquete
--             no posee tarifa vigente (fecha_fin IS NULL) en HIST_PRECIOS.
-- Entrada   : Salida temporal 20/12/2026 para paquete (1, 1) (tarifa cerrada).
-- Esperado  : Excepción ORA-20011 y ROLLBACK.
-- -----------------------------------------------------------------------------
begin
    insert into CALENDARIO_ANUAL (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion)
    values (date '2026-12-20', 1, 1, 'Salida temporal sin tarifa vigente');

    sp_ri01_val_salida_contrato(1, 1, date '2026-12-20');
    rollback;
    dbms_output.put_line('[FAIL] CP-RI01-06 | Se esperaba ORA-20011 por ausencia de tarifa vigente.');
exception
    when others then
        rollback;
        if sqlcode = -20011 then
            dbms_output.put_line('[PASS] CP-RI01-06 | Rechazo esperado ORA-20011: ' || sqlerrm);
        else
            dbms_output.put_line('[FAIL] CP-RI01-06 | Codigo inesperado (' || sqlcode || '): ' || sqlerrm);
        end if;
end;
/


-- =============================================================================
-- SECCIÓN 2: FUNCIONES ALMACENADAS
-- =============================================================================


-- #############################################################################
-- 2.1. FUNCIÓN: fn_calcular_edad_viajero (Cálculo dinámico — Onassis)
-- #############################################################################

-- -----------------------------------------------------------------------------
-- CP-FNEDAD-01 | Objeto: fn_calcular_edad_viajero | Tipo: POSITIVO
-- Objetivo  : Calcular edad exacta el mismo día del cumpleaños.
-- Entrada   : Nacimiento 01/01/1980, referencia 01/01/2026.
-- Esperado  : Retorna 46.
-- -----------------------------------------------------------------------------
declare
    v_edad number;
begin
    v_edad := fn_calcular_edad_viajero(date '1980-01-01', date '2026-01-01');
    if v_edad = 46 then
        dbms_output.put_line('[PASS] CP-FNEDAD-01 | Edad exacta en cumpleanos = ' || v_edad);
    else
        dbms_output.put_line('[FAIL] CP-FNEDAD-01 | Esperado 46, obtenido ' || nvl(to_char(v_edad), 'NULL'));
    end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-FNEDAD-02 | Objeto: fn_calcular_edad_viajero | Tipo: BORDE
-- Objetivo  : Verificar que 1 día antes del cumpleaños aún no suma el nuevo año.
-- Entrada   : Nacimiento 15/05/1985, referencia 14/05/2026.
-- Esperado  : Retorna 40 (no 41).
-- -----------------------------------------------------------------------------
declare
    v_edad number;
begin
    v_edad := fn_calcular_edad_viajero(date '1985-05-15', date '2026-05-14');
    if v_edad = 40 then
        dbms_output.put_line('[PASS] CP-FNEDAD-02 | Un dia antes de cumplir 41 retorna ' || v_edad);
    else
        dbms_output.put_line('[FAIL] CP-FNEDAD-02 | Esperado 40, obtenido ' || nvl(to_char(v_edad), 'NULL'));
    end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-FNEDAD-03 | Objeto: fn_calcular_edad_viajero | Tipo: POSITIVO (INTEGRACIÓN SQL)
-- Objetivo  : Invocar la función desde SQL con valor por defecto (SYSDATE)
--             sobre la tabla VIAJEROS.
-- Entrada   : Viajero 1 (Carlos Andrés Pérez Gómez, 01/01/1980) sin 2do parámetro.
-- Esperado  : Coincide con TRUNC(MONTHS_BETWEEN(TRUNC(SYSDATE), fecha_nacimiento)/12).
-- -----------------------------------------------------------------------------
declare
    v_edad     number;
    v_esperado number;
begin
    select fn_calcular_edad_viajero(fecha_nacimiento),
           trunc(months_between(trunc(sysdate), trunc(fecha_nacimiento)) / 12)
    into   v_edad, v_esperado
    from   VIAJEROS
    where  id_general = 1;

    if v_edad = v_esperado then
        dbms_output.put_line('[PASS] CP-FNEDAD-03 | Edad SYSDATE en VIAJEROS (id=1) = ' || v_edad || ' anios.');
    else
        dbms_output.put_line('[FAIL] CP-FNEDAD-03 | Esperado ' || v_esperado || ', obtenido ' || nvl(to_char(v_edad), 'NULL'));
    end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-FNEDAD-04 | Objeto: fn_calcular_edad_viajero | Tipo: BORDE (BISIESTO)
-- Objetivo  : Verificar cálculo correcto para nacido en año bisiesto (29/02/2000).
-- Entrada   : Nacimiento 29/02/2000, referencia 01/03/2026.
-- Esperado  : Retorna 26.
-- -----------------------------------------------------------------------------
declare
    v_edad number;
begin
    v_edad := fn_calcular_edad_viajero(date '2000-02-29', date '2026-03-01');
    if v_edad = 26 then
        dbms_output.put_line('[PASS] CP-FNEDAD-04 | Nacido bisiesto (29/02/2000) al 01/03/2026 = ' || v_edad);
    else
        dbms_output.put_line('[FAIL] CP-FNEDAD-04 | Esperado 26, obtenido ' || nvl(to_char(v_edad), 'NULL'));
    end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-FNEDAD-05 | Objeto: fn_calcular_edad_viajero | Tipo: BORDE (FECHA FUTURA)
-- Objetivo  : Garantizar que nunca retorne edades negativas si fecha_nacimiento > fecha_ref.
-- Entrada   : Nacimiento 01/01/2030, referencia 08/12/2026.
-- Esperado  : Retorna 0.
-- -----------------------------------------------------------------------------
declare
    v_edad number;
begin
    v_edad := fn_calcular_edad_viajero(date '2030-01-01', date '2026-12-08');
    if v_edad = 0 then
        dbms_output.put_line('[PASS] CP-FNEDAD-05 | Fecha futura acotada correctamente a 0.');
    else
        dbms_output.put_line('[FAIL] CP-FNEDAD-05 | Esperado 0, obtenido ' || nvl(to_char(v_edad), 'NULL'));
    end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-FNEDAD-06 | Objeto: fn_calcular_edad_viajero | Tipo: NEGATIVO (NULL SAFETY)
-- Objetivo  : Verificar que retorne NULL de forma segura ante fecha_nacimiento NULL.
-- Entrada   : p_fecha_nacimiento => NULL, referencia 08/12/2026.
-- Esperado  : Retorna NULL sin lanzar excepción.
-- -----------------------------------------------------------------------------
declare
    v_edad number;
begin
    v_edad := fn_calcular_edad_viajero(null, date '2026-12-08');
    if v_edad is null then
        dbms_output.put_line('[PASS] CP-FNEDAD-06 | Fecha nacimiento NULL retorna NULL sin error.');
    else
        dbms_output.put_line('[FAIL] CP-FNEDAD-06 | Esperado NULL, obtenido ' || v_edad);
    end if;
end;
/


-- #############################################################################
-- 2.2. FUNCIÓN: fn_ri02_convertir_usd_eur (Regla RI-02 — Cristian)
-- #############################################################################

-- -----------------------------------------------------------------------------
-- CP-RI02-01 | Objeto: fn_ri02_convertir_usd_eur | Tipo: POSITIVO (MIXTO UE)
-- Regla     : RI-02
-- Objetivo  : Convertir USD a EUR para paquete multi-destino con al menos una
--             parada en Europa/UE (Paquete 2,2: Caracas + París).
-- Entrada   : Paquete (2, 2), monto 2000.00 USD, tasa 0.92.
-- Esperado  : Retorna 1840.00 EUR.
-- -----------------------------------------------------------------------------
declare
    v_eur number;
begin
    v_eur := fn_ri02_convertir_usd_eur(2, 2, 2000.00, 0.92);
    if v_eur = 1840 then
        dbms_output.put_line('[PASS] CP-RI02-01 | Paquete mixto UE (2,2): $2,000 * 0.92 = EUR ' || v_eur);
    else
        dbms_output.put_line('[FAIL] CP-RI02-01 | Esperado 1840, obtenido ' || nvl(to_char(v_eur), 'NULL'));
    end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI02-02 | Objeto: fn_ri02_convertir_usd_eur | Tipo: POSITIVO (100% UE)
-- Regla     : RI-02
-- Objetivo  : Convertir USD a EUR para paquete exclusivamente europeo (París).
-- Entrada   : Paquete (3, 3) París Romántico, monto 1800.00 USD, tasa 0.92.
-- Esperado  : Retorna 1656.00 EUR.
-- -----------------------------------------------------------------------------
declare
    v_eur number;
begin
    v_eur := fn_ri02_convertir_usd_eur(3, 3, 1800.00, 0.92);
    if v_eur = 1656 then
        dbms_output.put_line('[PASS] CP-RI02-02 | Paquete 100% UE (3,3): $1,800 * 0.92 = EUR ' || v_eur);
    else
        dbms_output.put_line('[FAIL] CP-RI02-02 | Esperado 1656, obtenido ' || nvl(to_char(v_eur), 'NULL'));
    end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI02-03 | Objeto: fn_ri02_convertir_usd_eur | Tipo: POSITIVO (REDONDEO)
-- Regla     : RI-02
-- Objetivo  : Verificar redondeo exacto a 2 decimales en paquete con Italia (UE).
-- Entrada   : Paquete (5, 5) Tokio & Kioto (incluye Roma), monto 2500.33, tasa 0.917.
-- Esperado  : Retorna 2292.80 (ROUND(2500.33 * 0.917, 2)).
-- -----------------------------------------------------------------------------
declare
    v_eur number;
begin
    v_eur := fn_ri02_convertir_usd_eur(5, 5, 2500.33, 0.917);
    if v_eur = 2292.8 then
        dbms_output.put_line('[PASS] CP-RI02-03 | Redondeo 2 decimales (5,5): EUR ' || to_char(v_eur, 'FM999,990.00'));
    else
        dbms_output.put_line('[FAIL] CP-RI02-03 | Esperado 2292.80, obtenido ' || nvl(to_char(v_eur), 'NULL'));
    end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI02-04 | Objeto: fn_ri02_convertir_usd_eur | Tipo: NEGATIVO (NO UE — ÁFRICA)
-- Regla     : RI-02
-- Objetivo  : Confirmar que retorna NULL cuando el paquete no incluye destinos UE.
-- Entrada   : Paquete (6, 6) Safari Kenia (Nairobi, AF), monto 3000.00, tasa 0.92.
-- Esperado  : Retorna NULL (no aplica conversión a euros).
-- -----------------------------------------------------------------------------
declare
    v_eur number;
begin
    v_eur := fn_ri02_convertir_usd_eur(6, 6, 3000.00, 0.92);
    if v_eur is null then
        dbms_output.put_line('[PASS] CP-RI02-04 | Paquete fuera de UE (6,6 Kenia) retorna NULL.');
    else
        dbms_output.put_line('[FAIL] CP-RI02-04 | Esperado NULL, obtenido ' || v_eur);
    end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI02-05 | Objeto: fn_ri02_convertir_usd_eur | Tipo: NEGATIVO (NO UE — AMÉRICA)
-- Regla     : RI-02
-- Objetivo  : Confirmar que retorna NULL para destinos en Norteamérica (USACC/AM).
-- Entrada   : Paquete (8, 8) Ruta 66 USA (Nueva York, AM), monto 1900.00, tasa 0.92.
-- Esperado  : Retorna NULL.
-- -----------------------------------------------------------------------------
declare
    v_eur number;
begin
    v_eur := fn_ri02_convertir_usd_eur(8, 8, 1900.00, 0.92);
    if v_eur is null then
        dbms_output.put_line('[PASS] CP-RI02-05 | Paquete fuera de UE (8,8 EE.UU.) retorna NULL.');
    else
        dbms_output.put_line('[FAIL] CP-RI02-05 | Esperado NULL, obtenido ' || v_eur);
    end if;
end;
/

-- -----------------------------------------------------------------------------
-- CP-RI02-06 | Objeto: fn_ri02_convertir_usd_eur | Tipo: BORDE (INEXISTENTE)
-- Regla     : RI-02
-- Objetivo  : Verificar manejo seguro (retorna NULL sin error) ante paquete inexistente.
-- Entrada   : Paquete inexistente (99, 99), monto 1000.00, tasa 0.92.
-- Esperado  : Retorna NULL sin lanzar excepción.
-- -----------------------------------------------------------------------------
declare
    v_eur number;
begin
    v_eur := fn_ri02_convertir_usd_eur(99, 99, 1000.00, 0.92);
    if v_eur is null then
        dbms_output.put_line('[PASS] CP-RI02-06 | Paquete inexistente (99,99) retorna NULL sin error.');
    else
        dbms_output.put_line('[FAIL] CP-RI02-06 | Esperado NULL, obtenido ' || v_eur);
    end if;
end;
/


-- =============================================================================
-- SECCIÓN 3: VERIFICACIÓN DE TRIGGERS DML (REGLA DE ARQUITECTURA DEL PROYECTO)
-- =============================================================================
-- Por especificación del proyecto (scripts/03_plsql_programas_triggers.sql),
-- no se implementan triggers DML sobre tablas de Entrada (E) ni Salida (S) para
-- evitar mutating tables (ORA-04091) y centralizar las reglas dinámicas en
-- procedimientos almacenados transaccionales.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- CP-TRG-01 | Objeto: USER_TRIGGERS | Tipo: VERIFICACIÓN ARQUITECTÓNICA
-- Objetivo  : Confirmar que el esquema no contiene triggers DML no autorizados
--             y que los 8 programas PL/SQL (6 procedures + 2 functions) están VALID.
-- Esperado  : 0 triggers DML y 8 objetos PL/SQL en estado VALID.
-- -----------------------------------------------------------------------------
declare
    v_triggers number;
    v_validos  number;
begin
    select count(*) into v_triggers
    from all_triggers
    where owner = sys_context('USERENV', 'CURRENT_SCHEMA');

    select count(*) into v_validos
    from all_objects
    where owner = sys_context('USERENV', 'CURRENT_SCHEMA')
      and object_type in ('PROCEDURE', 'FUNCTION')
      and status = 'VALID';

    if v_triggers = 0 and v_validos >= 8 then
        dbms_output.put_line('[PASS] CP-TRG-01 | Verificacion arquitectonica OK: 0 triggers DML y ' || v_validos || ' programas PL/SQL VALID.');
    else
        dbms_output.put_line('[FAIL] CP-TRG-01 | Triggers=' || v_triggers || ', Programas VALID=' || v_validos);
    end if;
end;
/
