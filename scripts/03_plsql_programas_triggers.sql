-- =============================================================================
-- PROYECTO DE BASE DE DATOS (SBD1) - GRUPO 7
-- SCRIPT 03: PROGRAMAS ALMACENADOS Y TRIGGERS (PL/SQL)
-- Motor: Oracle Database 21c Express Edition (XE)
-- Descripción: Triggers, procedimientos almacenados, funciones y cursores de
--              referencia (SYS_REFCURSOR) para reglas de integridad y reportes.
-- =============================================================================


-- =============================================================================
-- SECCIÓN 1: ONASSIS TORREALBA
-- =============================================================================

-- [Registrar aquí los bloques PL/SQL (CREATE OR REPLACE TRIGGER / PROCEDURE /
--  FUNCTION) correspondientes a Onassis Torrealba]

create or replace procedure sp_ri11_registrar_itinerario (
    p_id_paq_turist in ITINERARIOS.ID_PAQ_TURIST%type,
    p_id_agencia_viajes in ITINERARIOS.ID_AGEN_VIAJES%type,
    p_id_ciudad in ITINERARIOS.ID_CIUDAD%type,
    p_id_pais in ITINERARIOS.ID_PAIS%type,
    p_secuencia in ITINERARIOS.SECUENCIA%type,
    p_estadia_dias in ITINERARIOS.ESTADIA_DIAS%type
)as
    v_duracion_total PAQUETE_TURISTICO.DURACION_TOTAL_DIAS%type;
    v_dias_acumulados number(5);
    v_total_nuevo number(5);
    begin
        if (p_estadia_dias is null) or (p_estadia_dias <= 0) then
            raise_application_error(-20001, 'RI-11: Los dias de estadia no pueden ser null y deben ser mayores a 0');
        end if;

        begin
            select DURACION_TOTAL_DIAS
            into   v_duracion_total
            from   PAQUETE_TURISTICO
            where  id = p_id_paq_turist
            and    ID_AGENCIA_VIAJES = p_id_agencia_viajes;
        exception when no_data_found then
            raise_application_error(-20002, 'RI-11: El paquete turistico(' || p_id_paq_turist || ', agencia ' || p_id_agencia_viajes || ') no existe.');
        end;

        select nvl(sum(ESTADIA_DIAS), 0)
        into v_dias_acumulados
        from ITINERARIOS
        where ID_PAQ_TURIST = p_id_paq_turist
        and ID_AGEN_VIAJES = p_id_agencia_viajes;

        v_total_nuevo := v_dias_acumulados + p_estadia_dias;

        if v_total_nuevo > v_duracion_total then
            raise_application_error(-20003, 'RI-11: La sumatoria de dias (' || v_total_nuevo ||
                                            ') supera la duracion total del paquete (' || v_duracion_total ||
                                            ' dias). Dias disponibles restantes: ' ||
                                            (v_duracion_total - v_dias_acumulados) || '.'
            );
        end if;

        INSERT INTO ITINERARIOS(id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias)
        VALUES                 (p_id_paq_turist, p_id_agencia_viajes, p_id_ciudad, p_id_pais, p_secuencia, p_estadia_dias);
    end;
/


-- =============================================================================
-- SECCIÓN 2: CRISTIAN TERÁN
-- =============================================================================

-- [Registrar aquí los bloques PL/SQL (CREATE OR REPLACE TRIGGER / PROCEDURE /
--  FUNCTION) correspondientes a Cristian Terán]

